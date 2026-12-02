import 'package:exam_app_elevate/config/di/di.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/extensions/view_width_and_heigth.dart';
import 'package:exam_app_elevate/core/widgets/back_button.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:exam_app_elevate/core/utils/validators.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: MyBackButton(),
        title: Text(
          AppStrings.passwordTitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
      body: BlocProvider(
        create: (_) => getIt<ForgetPasswordViewModel>(),
        child: BlocConsumer<ForgetPasswordViewModel, ForgetPasswordState>(
          listenWhen: (previous, current) =>
              previous.state.isLoading && !current.state.isLoading,
          listener: (context, state) {
            if (state.state.errMsg != null) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.state.errMsg!)));
              return;
            }

            Navigator.of(context).pushNamed(
              AppRoutes.verificationCode,
              arguments: context.read<ForgetPasswordViewModel>(),
            );
          },
          builder: (context, state) {
            final isLoading = state.state.isLoading;

            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      Text(
                        AppStrings.forgetPasswordTitle,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AppStrings.forgetPasswordDescription,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 35),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: TextFormField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.done,
                          enabled: !isLoading,
                          validator: AppValidators.email,
                          onFieldSubmitted: (_) => _continue(context),
                          decoration: InputDecoration(
                            labelText: AppStrings.email,
                            hintText: AppStrings.enterYourEmail,
                          ),
                        ),
                      ),
                      const SizedBox(height: 50),
                      SizedBox(
                        width: context.viewWidth * 0.9,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () => _continue(context),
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

  void _continue(BuildContext context) {
    if (formKey.currentState?.validate() != true) {
      return;
    }

    final email = emailController.text.trim();
    FocusScope.of(context).unfocus();
    context.read<ForgetPasswordViewModel>().sendEmailForResetPassword(email);
  }
}
