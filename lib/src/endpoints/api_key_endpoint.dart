import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Endpoint for managing API keys and webhooks (requires authentication).
class ApiKeyEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Generate a new API key for the authenticated user's account.
  /// Returns the raw key (only shown once).
  Future<String> createApiKey(
    Session session, {
    required UuidValue accountId,
    required String name,
    String? permissions,
  }) async {
    // Generate a 48-char random key
    final random = Random.secure();
    final bytes = List<int>.generate(36, (_) => random.nextInt(256));
    final rawKey = 'lum_${base64Url.encode(bytes).replaceAll('=', '')}';

    final keyHash = sha256.convert(utf8.encode(rawKey)).toString();

    await ApiKey.db.insertRow(
      session,
      ApiKey(
        accountId: accountId,
        keyHash: keyHash,
        name: name,
        permissions: permissions,
        active: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    return rawKey;
  }

  /// List all API keys for an account (without revealing the actual key).
  Future<List<ApiKey>> listApiKeys(
    Session session, {
    required UuidValue accountId,
  }) async {
    return ApiKey.db.find(
      session,
      where: (t) => t.accountId.equals(accountId),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  /// Revoke an API key.
  Future<bool> revokeApiKey(
    Session session, {
    required int apiKeyId,
  }) async {
    final key = await ApiKey.db.findById(session, apiKeyId);
    if (key == null) return false;

    key.active = false;
    await ApiKey.db.updateRow(session, key);
    return true;
  }

  /// Register a new webhook.
  Future<Webhook> createWebhook(
    Session session, {
    required UuidValue accountId,
    required String url,
    List<String>? events,
  }) async {
    final secret = _generateWebhookSecret();
    final webhook = Webhook(
      accountId: accountId,
      url: url,
      events: events != null ? jsonEncode(events) : null,
      active: true,
      secret: secret,
      createdAt: DateTime.now().toUtc(),
    );

    return Webhook.db.insertRow(session, webhook);
  }

  /// List all webhooks for an account.
  Future<List<Webhook>> listWebhooks(
    Session session, {
    required UuidValue accountId,
  }) async {
    return Webhook.db.find(
      session,
      where: (t) => t.accountId.equals(accountId),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  /// Update a webhook.
  Future<Webhook?> updateWebhook(
    Session session, {
    required int webhookId,
    String? url,
    List<String>? events,
    bool? active,
  }) async {
    final webhook = await Webhook.db.findById(session, webhookId);
    if (webhook == null) return null;

    if (url != null) webhook.url = url;
    if (events != null) webhook.events = jsonEncode(events);
    if (active != null) webhook.active = active;

    return Webhook.db.updateRow(session, webhook);
  }

  /// Delete a webhook.
  Future<bool> deleteWebhook(
    Session session, {
    required int webhookId,
  }) async {
    final webhook = await Webhook.db.findById(session, webhookId);
    if (webhook == null) return false;

    await Webhook.db.deleteRow(session, webhook);
    return true;
  }

  /// Generate a cryptographically secure webhook secret (64 hex chars).
  static String _generateWebhookSecret() {
    final random = Random.secure();
    return List.generate(32, (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
  }
}
