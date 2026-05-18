import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/api/api_client.dart';
import '../../shared/models/ticket_model.dart';
import '../../shared/widgets/hud_frame.dart';
import 'email_step.dart';
import 'otp_step.dart';

/// Shared provider so TicketScreen can read the ticket set after verify.
final currentTicketProvider = StateProvider<TicketModel?>((ref) => null);

class RegisterForm extends ConsumerStatefulWidget {
  const RegisterForm({super.key});

  @override
  ConsumerState<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends ConsumerState<RegisterForm> {
  int _step = 0; // 0 = email, 1 = otp
  String _email = '';
  String _displayName = '';
  bool _isLoading = false;

  Future<void> _onEmailSubmit(String email, String displayName) async {
    setState(() => _isLoading = true);
    try {
      await apiClient.register(email, displayName);
      _email = email;
      _displayName = displayName;
      setState(() {
        _step = 1;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) _showError(e.toString());
    }
  }

  Future<void> _onOtpSubmit(String otp) async {
    setState(() => _isLoading = true);
    try {
      final ticket = await apiClient.verify(_email, otp);
      ref.read(currentTicketProvider.notifier).state = ticket;
      if (mounted) {
        final encodedName = Uri.encodeComponent(ticket.displayName);
        context.go('/ticket/${ticket.ticketId}?name=$encodedName');
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) _showError(e.toString());
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return HudFrame(
      padding: const EdgeInsets.all(24),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: child,
        ),
        child: _step == 0
            ? EmailStep(
                key: const ValueKey('email'),
                onSubmit: _onEmailSubmit,
                isLoading: _isLoading,
              )
            : OtpStep(
                key: const ValueKey('otp'),
                email: _email,
                onSubmit: _onOtpSubmit,
                onBack: () => setState(() {
                  _step = 0;
                  _isLoading = false;
                }),
                isLoading: _isLoading,
              ),
      ),
    );
  }
}
