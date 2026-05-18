import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';

class EmailStep extends StatefulWidget {
  final void Function(String email, String displayName) onSubmit;
  final bool isLoading;

  const EmailStep({
    super.key,
    required this.onSubmit,
    this.isLoading = false,
  });

  @override
  State<EmailStep> createState() => _EmailStepState();
}

class _EmailStepState extends State<EmailStep> {
  late final FormGroup _form;
  bool _privacyAccepted = false;
  bool _showPrivacyError = false;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      'email': FormControl<String>(
        validators: [Validators.required, Validators.email],
      ),
      'displayName': FormControl<String>(
        validators: [Validators.required, Validators.minLength(2)],
      ),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_privacyAccepted) {
      HapticFeedback.lightImpact();
      setState(() => _showPrivacyError = true);
      return;
    }
    if (_form.valid) {
      HapticFeedback.mediumImpact();
      widget.onSubmit(
        _form.control('email').value as String,
        _form.control('displayName').value as String,
      );
    } else {
      _form.markAllAsTouched();
    }
  }

  InputDecoration _dec(String label, {String? placeholder, String? hint}) =>
      InputDecoration(
        labelText: label,
        hintText: placeholder,
        hintStyle: AppTypography.small.copyWith(color: AppColors.labelTertiary),
        helperText: hint,
        helperStyle: AppTypography.xs.copyWith(color: AppColors.labelTertiary),
        labelStyle:
            AppTypography.small.copyWith(color: AppColors.labelSecondary),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: AppColors.hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: AppColors.hudRed, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: AppColors.hudRedBright),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide:
              const BorderSide(color: AppColors.hudRedBright, width: 1.5),
        ),
        filled: true,
        fillColor: AppColors.surface,
        errorStyle:
            AppTypography.xs.copyWith(color: AppColors.hudRedBright),
      );

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Eyebrow
          Text(
            '● REGISTRO · TRIPULANTE',
            style: AppTypography.xs.copyWith(
              color: AppColors.hudRed,
              letterSpacing: 2.0,
            ),
          ),
          const SizedBox(height: 8),
          // Title
          Text('RESERVA TU TICKET', style: AppTypography.h1),
          const SizedBox(height: 12),
          // Subtitle
          Text(
            'Acceso libre durante la ventana de despegue. Confirmación por email con código de 6 dígitos. Toma menos de un minuto.',
            style:
                AppTypography.small.copyWith(color: AppColors.labelSecondary),
          ),
          const SizedBox(height: 28),
          // Email
          ReactiveTextField<String>(
            formControlName: 'email',
            keyboardType: TextInputType.emailAddress,
            style: AppTypography.body,
            decoration: _dec('Correo', placeholder: 'tu@correo.com'),
            validationMessages: {
              ValidationMessage.required: (_) => 'Campo requerido',
              ValidationMessage.email: (_) => 'Email inválido',
            },
          ),
          const SizedBox(height: 16),
          // Display name
          ReactiveTextField<String>(
            formControlName: 'displayName',
            style: AppTypography.body,
            decoration: _dec(
              'Nombre para mostrar',
              placeholder: 'Bruno Villarreal',
              hint: 'Aparecerá grabado en tu ticket',
            ),
            validationMessages: {
              ValidationMessage.required: (_) => 'Campo requerido',
              ValidationMessage.minLength: (_) => 'Mínimo 2 caracteres',
            },
          ),
          const SizedBox(height: 20),
          // Privacy checkbox
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: _privacyAccepted,
                onChanged: (v) => setState(() {
                  _privacyAccepted = v ?? false;
                  if (_privacyAccepted) _showPrivacyError = false;
                }),
                activeColor: AppColors.hudRed,
                checkColor: AppColors.labelPrimary,
                side: BorderSide(
                  color: _showPrivacyError
                      ? AppColors.hudRedBright
                      : AppColors.hairline,
                ),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 11),
                  child: RichText(
                    text: TextSpan(
                      style: AppTypography.small
                          .copyWith(color: AppColors.labelSecondary),
                      children: [
                        const TextSpan(text: 'He leído y acepto el '),
                        WidgetSpan(
                          child: GestureDetector(
                            onTap: () => context.go('/privacy'),
                            child: Text(
                              'aviso de privacidad',
                              style: AppTypography.small.copyWith(
                                color: AppColors.hudRed,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.hudRed,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (_showPrivacyError)
            Padding(
              padding: const EdgeInsets.only(left: 12, top: 4),
              child: Text(
                'Debes aceptar el aviso de privacidad',
                style:
                    AppTypography.xs.copyWith(color: AppColors.hudRedBright),
              ),
            ),
          const SizedBox(height: 24),
          // Submit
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
                      'RESERVAR MI TICKET',
                      style: AppTypography.xs.copyWith(
                        letterSpacing: 1.5,
                        color: AppColors.labelPrimary,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 16),
          // Legal
          Text(
            'Grupo Server / Kimal (Saltillo, MX) trata tu correo y nombre para emitir tu ticket coleccionable y enviarte el código de confirmación. No compartimos tus datos con terceros.',
            style: AppTypography.xs.copyWith(color: AppColors.labelTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
