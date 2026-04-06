import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Public REST API with API key authentication.
/// Mounted at /api/v1/* — returns JSON responses.
///
/// Authentication: Include `X-Api-Key: <key>` header.
/// Rate limiting: 60 requests/minute per API key (Redis-backed when available).
class PublicApiRoute extends Route {
  /// In-memory fallback rate limiter: keyHash -> list of request timestamps.
  final Map<String, List<DateTime>> _rateLimits = {};
  static const int _maxRequestsPerMinute = 60;

  PublicApiRoute() : super(methods: {Method.get, Method.post});

  /// Check rate limit. Uses Redis-backed local cache if available, falls back to in-memory.
  Future<bool> _isRateLimited(Session session, String keyHash) async {
    try {
      final cache = session.caches.local;
      final redisKey = 'ratelimit:$keyHash';
      final cached = await cache.get<int>(redisKey);
      if (cached != null && cached >= _maxRequestsPerMinute) {
        return true;
      }
      await cache.put<int>(
        redisKey,
        (cached ?? 0) + 1,
        lifetime: const Duration(minutes: 1),
      );
      return false;
    } catch (_) {
      // Cache not available — fall back to in-memory
      return _isRateLimitedInMemory(keyHash);
    }
  }

  bool _isRateLimitedInMemory(String keyHash) {
    final now = DateTime.now().toUtc();
    final oneMinuteAgo = now.subtract(const Duration(minutes: 1));

    _rateLimits[keyHash] ??= [];
    _rateLimits[keyHash]!.removeWhere((t) => t.isBefore(oneMinuteAgo));

    if (_rateLimits[keyHash]!.length >= _maxRequestsPerMinute) {
      return true;
    }
    _rateLimits[keyHash]!.add(now);
    return false;
  }

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    // ── Authenticate ──────────────────────────────
    final apiKeyValues = request.headers['x-api-key'];
    if (apiKeyValues == null || apiKeyValues.isEmpty) {
      return _jsonError(401, 'Missing X-Api-Key header');
    }

    final rawKey = apiKeyValues.first;
    final keyHash = sha256.convert(utf8.encode(rawKey)).toString();

    final keys = await ApiKey.db.find(
      session,
      where: (t) => t.keyHash.equals(keyHash) & t.active.equals(true),
    );

    if (keys.isEmpty) {
      return _jsonError(401, 'Invalid API key');
    }

    final apiKey = keys.first;

    // ── Rate limiting ─────────────────────────────
    if (await _isRateLimited(session, keyHash)) {
      return _jsonError(429, 'Rate limit exceeded (60/min)');
    }

    // ── Route ─────────────────────────────────────
    final path = request.url.path;
    final segments = path.split('/').where((s) => s.isNotEmpty).toList();
    // Expected: /api/v1/{resource}[/{id}]
    // segments: [api, v1, resource, id?]

    if (segments.length < 3) {
      return _jsonError(404, 'Unknown endpoint');
    }

    final resource = segments[2];
    final resourceId = segments.length > 3 ? segments[3] : null;
    final accountId = apiKey.accountId;

    try {
      switch (resource) {
        case 'items':
          return await _handleItems(session, request, accountId, resourceId);
        case 'categories':
          return await _handleCategories(
              session, request, accountId, resourceId);
        case 'receipts':
          return await _handleReceipts(
              session, request, accountId, resourceId);
        case 'customers':
          return await _handleCustomers(
              session, request, accountId, resourceId);
        case 'inventory':
          return await _handleInventory(session, request, accountId);
        default:
          return _jsonError(404, 'Unknown resource: $resource');
      }
    } catch (e, st) {
      session.log('Public API error: $e\n$st', level: LogLevel.error);
      return _jsonError(500, 'Internal server error');
    }
  }

  // ── Items ───────────────────────────────────────
  Future<Result> _handleItems(Session session, Request request,
      UuidValue accountId, String? id) async {
    // Get stores linked to this account
    final storeIds = await _getAccountStoreIds(session, accountId);
    if (storeIds.isEmpty) return _jsonError(403, 'No stores linked');

    if (request.method == Method.get) {
      if (id != null) {
        final itemId = int.tryParse(id);
        if (itemId == null) return _jsonError(400, 'Invalid item ID');
        final item = await Item.db.findById(session, itemId);
        if (item == null || !storeIds.contains(item.storeId.toString())) {
          return _jsonError(404, 'Item not found');
        }
        return _jsonOk(item.toJson());
      }

      // List items for linked stores
      final storeId = _getQueryStoreId(request);
      if (storeId == null) {
        return _jsonError(400, 'storeId query parameter required');
      }
      if (!storeIds.contains(storeId.toString())) {
        return _jsonError(403, 'Store not linked to this API key');
      }
      final items = await Item.db.find(
        session,
        where: (t) => t.storeId.equals(storeId) & t.active.equals(true),
        limit: 100,
      );
      return _jsonOk(items.map((i) => i.toJson()).toList());
    }

    return _jsonError(405, 'Method not allowed');
  }

  // ── Categories ──────────────────────────────────
  Future<Result> _handleCategories(Session session, Request request,
      UuidValue accountId, String? id) async {
    final storeIds = await _getAccountStoreIds(session, accountId);
    if (storeIds.isEmpty) return _jsonError(403, 'No stores linked');

    if (request.method == Method.get) {
      if (id != null) {
        final catId = int.tryParse(id);
        if (catId == null) return _jsonError(400, 'Invalid category ID');
        final cat = await Category.db.findById(session, catId);
        if (cat == null || !storeIds.contains(cat.storeId.toString())) {
          return _jsonError(404, 'Category not found');
        }
        return _jsonOk(cat.toJson());
      }

      final storeId = _getQueryStoreId(request);
      if (storeId == null) {
        return _jsonError(400, 'storeId query parameter required');
      }
      if (!storeIds.contains(storeId.toString())) {
        return _jsonError(403, 'Access denied to this store');
      }
      final cats = await Category.db.find(
        session,
        where: (t) => t.storeId.equals(storeId),
        limit: 100,
      );
      return _jsonOk(cats.map((c) => c.toJson()).toList());
    }

    return _jsonError(405, 'Method not allowed');
  }

  // ── Receipts ────────────────────────────────────
  Future<Result> _handleReceipts(Session session, Request request,
      UuidValue accountId, String? id) async {
    final storeIds = await _getAccountStoreIds(session, accountId);
    if (storeIds.isEmpty) return _jsonError(403, 'No stores linked');

    if (request.method == Method.get) {
      if (id != null) {
        final rId = int.tryParse(id);
        if (rId == null) return _jsonError(400, 'Invalid receipt ID');
        final receipt = await Receipt.db.findById(session, rId);
        if (receipt == null ||
            !storeIds.contains(receipt.storeId.toString())) {
          return _jsonError(404, 'Receipt not found');
        }
        return _jsonOk(receipt.toJson());
      }

      final storeId = _getQueryStoreId(request);
      if (storeId == null) {
        return _jsonError(400, 'storeId query parameter required');
      }
      if (!storeIds.contains(storeId.toString())) {
        return _jsonError(403, 'Access denied to this store');
      }
      final receipts = await Receipt.db.find(
        session,
        where: (t) => t.storeId.equals(storeId),
        orderBy: (t) => t.createdAt,
        orderDescending: true,
        limit: 50,
      );
      return _jsonOk(receipts.map((r) => r.toJson()).toList());
    }

    return _jsonError(405, 'Method not allowed');
  }

  // ── Customers ───────────────────────────────────
  Future<Result> _handleCustomers(Session session, Request request,
      UuidValue accountId, String? id) async {
    final storeIds = await _getAccountStoreIds(session, accountId);
    if (storeIds.isEmpty) return _jsonError(403, 'No stores linked');

    if (request.method == Method.get) {
      if (id != null) {
        final cId = int.tryParse(id);
        if (cId == null) return _jsonError(400, 'Invalid customer ID');
        final cust = await Customer.db.findById(session, cId);
        if (cust == null || !storeIds.contains(cust.storeId.toString())) {
          return _jsonError(404, 'Customer not found');
        }
        return _jsonOk(cust.toJson());
      }

      final storeId = _getQueryStoreId(request);
      if (storeId == null) {
        return _jsonError(400, 'storeId query parameter required');
      }
      if (!storeIds.contains(storeId.toString())) {
        return _jsonError(403, 'Access denied to this store');
      }
      final customers = await Customer.db.find(
        session,
        where: (t) => t.storeId.equals(storeId),
        limit: 100,
      );
      return _jsonOk(customers.map((c) => c.toJson()).toList());
    }

    return _jsonError(405, 'Method not allowed');
  }

  // ── Inventory ───────────────────────────────────
  Future<Result> _handleInventory(
      Session session, Request request, UuidValue accountId) async {
    final storeIds = await _getAccountStoreIds(session, accountId);
    if (storeIds.isEmpty) return _jsonError(403, 'No stores linked');

    if (request.method == Method.get) {
      final storeId = _getQueryStoreId(request);
      if (storeId == null) {
        return _jsonError(400, 'storeId query parameter required');
      }
      if (!storeIds.contains(storeId.toString())) {
        return _jsonError(403, 'Access denied to this store');
      }
      final inventory = await InventoryLevel.db.find(
        session,
        where: (t) => t.storeId.equals(storeId),
        limit: 200,
      );
      return _jsonOk(inventory.map((i) => i.toJson()).toList());
    }

    return _jsonError(405, 'Method not allowed');
  }

  // ── Helpers ─────────────────────────────────────
  Future<List<String>> _getAccountStoreIds(
      Session session, UuidValue accountId) async {
    final links = await AccountStore.db.find(
      session,
      where: (t) => t.accountId.equals(accountId),
    );
    return links.map((l) => l.storeId.toString()).toList();
  }

  UuidValue? _getQueryStoreId(Request request) {
    final s = request.url.queryParameters['storeId'];
    if (s == null) return null;
    try {
      return UuidValue.fromString(s);
    } catch (_) {
      return null;
    }
  }

  Result _jsonOk(Object data) {
    return Response.ok(
        body: Body.fromString(jsonEncode(data), mimeType: MimeType.json));
  }

  Result _jsonError(int statusCode, String message) {
    return Response(statusCode,
        body: Body.fromString(jsonEncode({'error': message}),
            mimeType: MimeType.json));
  }
}
