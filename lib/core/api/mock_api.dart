import 'dart:math';
import 'package:flutter/foundation.dart';
import '../../shared/models/ticket_model.dart';

class MockApi {
  static String? _currentOtp;
  static String? _pendingEmail;
  static String? _pendingDisplayName;

  static Future<void> register(String email, String displayName) async {
    await Future.delayed(const Duration(milliseconds: 500));
    const otp = '123456';
    _currentOtp = otp;
    _pendingEmail = email;
    _pendingDisplayName = displayName;
    debugPrint('╔══════════════════════════╗');
    debugPrint('║  OTP FIJO: $otp         ║');
    debugPrint('╚══════════════════════════╝');
  }

  static Future<TicketModel> verify(String email, String otp) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (otp != _currentOtp || email != _pendingEmail) {
      throw Exception('OTP inválido. Verifica el código en el debug console.');
    }
    return TicketModel(
      ticketId: 'STRAT-${DateTime.now().millisecondsSinceEpoch}',
      displayName: _pendingDisplayName!,
      email: email,
      ticketNumber: Random().nextInt(99998) + 1,
    );
  }
}
