import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/widgets/back_button.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_intent.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exam_app_elevate/core/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key, required this.viewModel});

  final ForgetPasswordViewModel viewModel;

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  bool obscurePassword = true;
  bool obscureConfirmation = true;

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: MyBackButton(),
        title: Text(
          AppStrings.resetPasswordTitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
      body: BlocProvider.value(
        value: widget.viewModel,
        child: BlocConsumer<ForgetPasswordViewModel, ForgetPasswordState>(
          listenWhen: (previous, current) =>
              previous.resetPasswordState.isLoading &&
              !current.resetPasswordState.isLoading,
          listener: (context, state) {
            if (state.resetPasswordState.errMsg != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.resetPasswordState.errMsg!)),
              );
              return;
            }

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                content: Text(AppStrings.resetPasswordSuccess),
              ),
            );

            Navigator.of(context)
                .popUntil((route) => route.settings.name == AppRoutes.signIn);
          },
          builder: (context, state) {
            final isLoading = state.resetPasswordState.isLoading;

            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      Text(
                        AppStrings.resetPasswordTitle,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          AppStrings.resetPasswordDescription,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(height: 50),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: StatefulBuilder(
                          builder: (context, setVisibilityState) {
                            return TextFormField(
                              controller: passwordController,
                              obscureText: obscurePassword,
                              enabled: !isLoading,
                              validator: AppValidators.password,
                              decoration: InputDecoration(
                                labelText: AppStrings.newPassword,
                                hintText: AppStrings.enterYourPassword,
                                suffixIcon: IconButton(
                                  onPressed: () => setVisibilityState(() {
                                    obscurePassword = !obscurePassword;
                                  }),
                                  icon: Icon(
                                    obscurePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: StatefulBuilder(
                          builder: (context, setVisibilityState) {
                            return TextFormField(
                              controller: confirmPasswordController,
                              obscureText: obscureConfirmation,
                              enabled: !isLoading,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _submit(context),
                              validator: (value) =>
                                  AppValidators.confirmPassword(
                                    value,
                                    passwordController.text,
                                  ),
                              decoration: InputDecoration(
                                labelText: AppStrings.confirmPassword,
                                hintText: AppStrings.confirmPasswordHint,
                                suffixIcon: IconButton(
                                  onPressed: () => setVisibilityState(() {
                                    obscureConfirmation = !obscureConfirmation;
                                  }),
                                  icon: Icon(
                                    obscureConfirmation
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                ),
                              ),
                            );
                          },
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
                            onPressed: isLoading
                                ? null
                                : () => _submit(context),
                            child: isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(AppStrings.continueButton),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _submit(BuildContext context) {
    if (formKey.currentState?.validate() != true) {
      return;
    }

    final password = passwordController.text;

    FocusScope.of(context).unfocus();
    context.read<ForgetPasswordViewModel>().handleIntent(
      ResetPasswordIntent(password),
    );
  }
}
