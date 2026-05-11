import 'package:flutter/material.dart';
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
    if (_form.valid) {
      widget.onSubmit(
        _form.control('email').value as String,
        _form.control('displayName').value as String,
      );
    } else {
      _form.markAllAsTouched();
    }
  }

  InputDecoration _dec(String label) => InputDecoration(
        labelText: label,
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
        errorStyle: AppTypography.xs.copyWith(color: AppColors.hudRedBright),
      );

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'ACCESO ANTICIPADO',
            style: AppTypography.xs
                .copyWith(color: AppColors.hudRed, letterSpacing: 2.0),
          ),
          const SizedBox(height: 8),
          Text('Registro de misión', style: AppTypography.h2),
          const SizedBox(height: 24),
          ReactiveTextField<String>(
            formControlName: 'email',
            keyboardType: TextInputType.emailAddress,
            style: AppTypography.body,
            decoration: _dec('Email'),
            validationMessages: {
              ValidationMessage.required: (_) => 'Campo requerido',
              ValidationMessage.email: (_) => 'Email inválido',
            },
          ),
          const SizedBox(height: 16),
          ReactiveTextField<String>(
            formControlName: 'displayName',
            style: AppTypography.body,
            decoration: _dec('Nombre de misión'),
            validationMessages: {
              ValidationMessage.required: (_) => 'Campo requerido',
              ValidationMessage.minLength: (_) => 'Mínimo 2 caracteres',
            },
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
                      'CONTINUAR',
                      style: AppTypography.xs.copyWith(
                        letterSpacing: 1.5,
                        color: AppColors.labelPrimary,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
