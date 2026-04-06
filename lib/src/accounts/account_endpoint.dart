import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:dbcrypt/dbcrypt.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Account management and SaaS subscription endpoints.
/// Public methods: register, login.
/// Admin methods (subscription/store management) require authenticated session.
class AccountEndpoint extends Endpoint {
  /// Verify the caller is authenticated. Throws if not.
  void _requireAuth(Session session) {
    final auth = session.authenticated;
    if (auth == null) {
      throw Exception('Authentication required');
    }
  }

  static final _bcrypt = DBCrypt();

  /// Hash password using bcrypt (cost factor 12).
  static String _hashPassword(String password) {
    final salt = _bcrypt.gensaltWithRounds(12);
    return _bcrypt.hashpw(password, salt);
  }

  /// Verify password against bcrypt hash. Also supports legacy salt$sha256 format.
  static bool _verifyPassword(String password, String storedHash) {
    if (storedHash.startsWith('\$2')) {
      // bcrypt hash
      return _bcrypt.checkpw(password, storedHash);
    }
    // Legacy: salt$sha256hash — upgrade on next login
    final parts = storedHash.split('\$');
    if (parts.length != 2) return false;
    final salt = parts[0];
    final hash = sha256.convert(utf8.encode('$salt\$$password')).toString();
    return '$salt\$$hash' == storedHash;
  }

  /// Sanitize account object before returning — strip passwordHash.
  static Account _sanitize(Account acc) {
    return acc.copyWith(passwordHash: '***');
  }

  /// Register — public (no login required).
  Future<Account> register(Session session, String email, String password, String name) async {
    final existing = await Account.db.find(session, where: (t) => t.email.equals(email.toLowerCase().trim()));
    if (existing.isNotEmpty) {
      throw Exception('Email already registered');
    }
    final passwordHash = _hashPassword(password);
    final account = await Account.db.insertRow(session, Account(
      uuid: UuidValue.fromString(Uuid().v4()),
      email: email.toLowerCase().trim(),
      passwordHash: passwordHash,
      name: name,
      createdAt: DateTime.now().toUtc(),
    ));
    return _sanitize(account);
  }

  /// Login — public (no login required).
  Future<Account?> login(Session session, String email, String password) async {
    final accounts = await Account.db.find(session, where: (t) => t.email.equals(email.toLowerCase().trim()));
    if (accounts.isEmpty) return null;
    final acc = accounts.first;
    if (!_verifyPassword(password, acc.passwordHash)) return null;

    // Auto-upgrade legacy SHA-256 hash to bcrypt on successful login
    if (!acc.passwordHash.startsWith('\$2')) {
      final upgraded = acc.copyWith(passwordHash: _hashPassword(password));
      await Account.db.updateRow(session, upgraded);
    }

    return _sanitize(acc);
  }

  Future<Subscription?> getSubscription(Session session, UuidValue accountId) async {
    final subs = await Subscription.db.find(session, where: (t) => t.accountId.equals(accountId), orderBy: (t) => t.activatedAt, orderDescending: true);
    return subs.isEmpty ? null : subs.first;
  }

  /// Activate subscription — requires login.
  Future<Subscription> activateSubscription(Session session, UuidValue accountId, String plan, DateTime? expiresAt, String? adminName) async {
    _requireAuth(session);
    return await Subscription.db.insertRow(session, Subscription(
      accountId: accountId,
      plan: plan,
      status: 'active',
      activatedAt: DateTime.now().toUtc(),
      expiresAt: expiresAt,
      activatedByAdmin: adminName,
    ));
  }

  /// Deactivate subscription — requires login.
  Future<bool> deactivateSubscription(Session session, int subscriptionId) async {
    _requireAuth(session);
    final sub = await Subscription.db.findById(session, subscriptionId);
    if (sub == null) return false;
    final updated = sub.copyWith(status: 'inactive');
    await Subscription.db.updateRow(session, updated);
    return true;
  }

  Future<bool> isSubscriptionValid(Session session, UuidValue accountId) async {
    final sub = await getSubscription(session, accountId);
    if (sub == null) return false;
    if (sub.status != 'active') return false;
    if (sub.expiresAt != null && sub.expiresAt!.isBefore(DateTime.now())) return false;
    return true;
  }

  /// Link store — requires login.
  Future<AccountStore> linkStore(Session session, UuidValue accountId, UuidValue storeId) async {
    _requireAuth(session);
    return await AccountStore.db.insertRow(session, AccountStore(accountId: accountId, storeId: storeId));
  }

  Future<List<AccountStore>> getLinkedStores(Session session, UuidValue accountId) async {
    return await AccountStore.db.find(session, where: (t) => t.accountId.equals(accountId));
  }
}
