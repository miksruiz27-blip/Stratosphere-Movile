import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';

class OtpStep extends StatefulWidget {
  final String email;
  final void Function(String otp) onSubmit;
  final VoidCallback onBack;
  final bool isLoading;

  const OtpStep({
    super.key,
    required this.email,
    required this.onSubmit,
    required this.onBack,
    this.isLoading = false,
  });

  @override
  State<OtpStep> createState() => _OtpStepState();
}

class _OtpStepState extends State<OtpStep> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _submit() {
    final code = _ctrl.text.trim();
    if (code.length == 6) {
      HapticFeedback.mediumImpact();
      widget.onSubmit(code);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'VERIFICACIÓN',
          style: AppTypography.xs
              .copyWith(color: AppColors.hudRed, letterSpacing: 2.0),
        ),
        const SizedBox(height: 8),
        Text('Código de acceso', style: AppTypography.h2),
        const SizedBox(height: 8),
        Text(
          'Enviamos un código a ${widget.email}\n(Ver debug console para el OTP)',
          style: AppTypography.small.copyWith(color: AppColors.labelSecondary),
        ),
        const SizedBox(height: 24),
        // 6-digit OTP field — centrado, tracking amplio
        Center(
          child: SizedBox(
            width: 230,
            child: TextField(
              controller: _ctrl,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              autofocus: true,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: AppTypography.h1.copyWith(
                letterSpacing: 14,
                color: AppColors.hudRedBright,
              ),
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: AppColors.surface,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(color: AppColors.hairline),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide:
                      const BorderSide(color: AppColors.hudRed, width: 1.5),
                ),
              ),
              onChanged: (v) {
                if (v.length == 6) _submit();
              },
            ),
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: widget.isLoading ? null : _submit,
            child: widget.isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.labelPrimary,
                    ),
                  )
                : Text(
                    'CONFIRMAR',
                    style: AppTypography.xs.copyWith(
                      letterSpacing: 1.5,
                      color: AppColors.labelPrimary,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: widget.isLoading ? null : widget.onBack,
          child: Text(
            'REGRESAR',
            style: AppTypography.xs.copyWith(
              color: AppColors.labelSecondary,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
