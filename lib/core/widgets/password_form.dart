import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/utils/validators.dart';
import 'package:flutter/material.dart';

class PasswordForm extends StatefulWidget {
  const PasswordForm({
    super.key,
    required this.onSubmit,
    this.isLoading = false,
    this.title = AppStrings.passwordFormTitle,
    this.description = AppStrings.passwordFormDescription,
    this.buttonLabel = AppStrings.continueButton,
  });

  final ValueChanged<String> onSubmit;
  final bool isLoading;
  final String title;
  final String description;
  final String buttonLabel;

  @override
  State<PasswordForm> createState() => _PasswordFormState();
}

class _PasswordFormState extends State<PasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmation = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Text(widget.title, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              widget.description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              enabled: !widget.isLoading,
              validator: AppValidators.password,
              decoration: InputDecoration(
                labelText: AppStrings.newPassword,
                hintText: AppStrings.enterYourPassword,
                suffixIcon: IconButton(
                  onPressed: widget.isLoading
                      ? null
                      : () => setState(() {
                          _obscurePassword = !_obscurePassword;
                        }),
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextFormField(
              controller: _confirmPasswordController,
              obscureText: _obscureConfirmation,
              enabled: !widget.isLoading,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(),
              validator: (value) => AppValidators.confirmPassword(
                value,
                _passwordController.text,
              ),
              decoration: InputDecoration(
                labelText: AppStrings.confirmPassword,
                hintText: AppStrings.confirmPasswordHint,
                suffixIcon: IconButton(
                  onPressed: widget.isLoading
                      ? null
                      : () => setState(() {
                          _obscureConfirmation = !_obscureConfirmation;
                        }),
                  icon: Icon(
                    _obscureConfirmation
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                onPressed: widget.isLoading ? null : _submit,
                child: widget.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(widget.buttonLabel),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;

    FocusScope.of(context).unfocus();
    widget.onSubmit(_passwordController.text);
  }
}
