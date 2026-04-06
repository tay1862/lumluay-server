import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

/// Email service for sending verification codes and notifications.
/// Uses SMTP when configured via environment variables, otherwise logs only.
///
/// Environment variables:
/// - SMTP_HOST: SMTP server host
/// - SMTP_PORT: SMTP server port (default 587)
/// - SMTP_USER: SMTP username
/// - SMTP_PASS: SMTP password
/// - SMTP_FROM: Sender email address
class EmailService {
  static String? get _smtpHost => Platform.environment['SMTP_HOST'];
  static String get _smtpPort => Platform.environment['SMTP_PORT'] ?? '587';
  static String? get _smtpUser => Platform.environment['SMTP_USER'];
  static String? get _smtpPass => Platform.environment['SMTP_PASS'];
  static String get _smtpFrom =>
      Platform.environment['SMTP_FROM'] ?? 'noreply@kanghan.site';

  static bool get isConfigured =>
      _smtpHost != null && _smtpUser != null && _smtpPass != null;

  /// Generate a 6-digit verification code.
  static String generateVerificationCode() {
    final random = Random.secure();
    return (100000 + random.nextInt(900000)).toString();
  }

  /// Send a verification code email.
  /// Returns true if sent successfully (or logged in dev mode).
  static Future<bool> sendVerificationCode(
    Session session,
    String toEmail,
    String code,
  ) async {
    final subject = 'Lumluay POS — Verification Code';
    final body = 'Your verification code is: $code\n\n'
        'This code expires in 10 minutes.\n'
        'If you did not request this, please ignore this email.';

    return sendEmail(session, toEmail, subject, body);
  }

  /// Send a generic email.
  static Future<bool> sendEmail(
    Session session,
    String to,
    String subject,
    String body,
  ) async {
    if (!isConfigured) {
      // SMTP not configured — log for development
      session.log(
        'EMAIL (dev mode, not sent): to=$to subject=$subject\n$body',
        level: LogLevel.info,
      );
      return true;
    }

    try {
      // Connect to SMTP server
      final socket = await SecureSocket.connect(
        _smtpHost!,
        int.parse(_smtpPort),
        timeout: const Duration(seconds: 10),
      );

      Future<String> readResponse() async {
        final data = await socket.first;
        return String.fromCharCodes(data).trim();
      }

      void send(String command) {
        socket.write('$command\r\n');
      }

      await readResponse(); // greeting
      send('EHLO lumluay');
      await readResponse();
      send('AUTH LOGIN');
      await readResponse();
      // Base64 encode credentials
      send(_base64Encode(_smtpUser!));
      await readResponse();
      send(_base64Encode(_smtpPass!));
      await readResponse();
      send('MAIL FROM:<$_smtpFrom>');
      await readResponse();
      send('RCPT TO:<$to>');
      await readResponse();
      send('DATA');
      await readResponse();
      send('From: $_smtpFrom');
      send('To: $to');
      send('Subject: $subject');
      send('Content-Type: text/plain; charset=UTF-8');
      send('');
      send(body);
      send('.');
      await readResponse();
      send('QUIT');
      await socket.close();

      session.log(
        'Email sent to $to: $subject',
        level: LogLevel.info,
      );
      return true;
    } catch (e) {
      session.log(
        'Failed to send email to $to: $e',
        level: LogLevel.error,
      );
      return false;
    }
  }

  static String _base64Encode(String input) {
    return base64.encode(utf8.encode(input));
  }
}
