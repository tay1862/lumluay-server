import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Webhook event types.
abstract class WebhookEvent {
  static const orderCreated = 'ORDER_CREATED';
  static const itemUpdated = 'ITEM_UPDATED';
  static const inventoryChanged = 'INVENTORY_CHANGED';

  static const all = [orderCreated, itemUpdated, inventoryChanged];
}

/// Service that delivers webhook payloads to registered URLs.
///
/// Usage from any endpoint:
///   await WebhookService.deliver(session, accountId, WebhookEvent.orderCreated, payload);
///
/// The delivery is fire-and-forget with retries. Failed deliveries are logged.
class WebhookService {
  static const int _maxRetries = 3;
  static const Duration _retryDelay = Duration(seconds: 5);

  /// Deliver a webhook event to all matching registered webhooks.
  static Future<void> deliver(
    Session session,
    UuidValue accountId,
    String event,
    Map<String, dynamic> payload,
  ) async {
    final webhooks = await Webhook.db.find(
      session,
      where: (t) =>
          t.accountId.equals(accountId) & t.active.equals(true),
    );

    for (final webhook in webhooks) {
      // Check if this webhook should receive this event
      if (webhook.events != null) {
        try {
          final events = (jsonDecode(webhook.events!) as List).cast<String>();
          if (!events.contains(event)) continue;
        } catch (_) {
          // If events field is malformed, skip
          continue;
        }
      }
      // events == null → subscribe to ALL events

      // Fire and forget — don't block the caller
      unawaited(_deliverToUrl(session, webhook, event, payload));
    }
  }

  /// Deliver a webhook event to ALL accounts linked to a store.
  static Future<void> deliverForStore(
    Session session,
    UuidValue storeId,
    String event,
    Map<String, dynamic> payload,
  ) async {
    final links = await AccountStore.db.find(
      session,
      where: (t) => t.storeId.equals(storeId),
    );
    for (final link in links) {
      await deliver(session, link.accountId, event, payload);
    }
  }

  static Future<void> _deliverToUrl(
    Session session,
    Webhook webhook,
    String event,
    Map<String, dynamic> payload,
  ) async {
    final body = jsonEncode({
      'event': event,
      'timestamp': DateTime.now().toUtc().toIso8601String(),
      'data': payload,
    });

    // HMAC signature so the receiver can verify the payload
    final signature = _sign(body, webhook.secret);

    for (var attempt = 0; attempt <= _maxRetries; attempt++) {
      try {
        final httpClient = HttpClient();
        httpClient.connectionTimeout = const Duration(seconds: 10);
        final uri = Uri.parse(webhook.url);
        final req = await httpClient.postUrl(uri);
        req.headers.set('Content-Type', 'application/json');
        req.headers.set('X-Webhook-Event', event);
        req.headers.set('X-Webhook-Signature', 'sha256=$signature');
        req.write(body);
        final response = await req.close();
        httpClient.close();

        if (response.statusCode >= 200 && response.statusCode < 300) {
          session.log(
            'Webhook delivered: $event → ${webhook.url} (${response.statusCode})',
            level: LogLevel.debug,
          );
          return; // Success
        }

        session.log(
          'Webhook delivery failed (attempt ${attempt + 1}): '
          '$event → ${webhook.url} HTTP ${response.statusCode}',
          level: LogLevel.warning,
        );
      } catch (e) {
        session.log(
          'Webhook delivery error (attempt ${attempt + 1}): '
          '$event → ${webhook.url}: $e',
          level: LogLevel.warning,
        );
      }

      if (attempt < _maxRetries) {
        await Future.delayed(_retryDelay * (attempt + 1));
      }
    }

    // All retries exhausted
    session.log(
      'Webhook delivery FAILED after ${_maxRetries + 1} attempts: '
      '$event → ${webhook.url}',
      level: LogLevel.error,
    );
  }

  static String _sign(String body, String secret) {
    final hmac = Hmac(sha256, utf8.encode(secret));
    return hmac.convert(utf8.encode(body)).toString();
  }
}
