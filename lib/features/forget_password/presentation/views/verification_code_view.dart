import 'package:exam_app_elevate/Config/Di/di.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/extensions/view_width_and_heigth.dart';
import 'package:exam_app_elevate/core/widgets/back_button.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/widgets/verification_code_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';

class VerificationCodeView extends StatefulWidget {
  const VerificationCodeView({super.key});

  @override
  State<VerificationCodeView> createState() => _VerificationCodeViewState();
}

class _VerificationCodeViewState extends State<VerificationCodeView> {
  String code = '';
  String? codeError;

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

            Navigator.of(context).pushNamed(AppRoutes.resetPassword);
          },
          builder: (context, state) {
            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Column(
                  children: [
                    Text(
                      AppStrings.verificationCodeTitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      AppStrings.verificationCodeDescription,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 35),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: VerificationCodeInput(
                        onChanged: (value) {
                          setState(() {
                            code = value;
                            codeError = null;
                          });
                        },
                      ),
                    ),
                    if (codeError != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        codeError!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],
                    const SizedBox(height: 50),
                    BlocBuilder<ForgetPasswordViewModel, ForgetPasswordState>(
                      builder: (context, state) {
                        return SizedBox(
                          width: context.viewWidth * 0.9,
                          child: ElevatedButton(
                            onPressed: state.state.isLoading
                                ? null
                                : () {
                                    if (code.length != 4) {
                                      setState(() {
                                        codeError =
                                            AppStrings.verificationCodeRequired;
                                      });
                                      return;
                                    }

                                    context
                                        .read<ForgetPasswordViewModel>()
                                        .verifyOTP(code);
                                  },
                            child: state.state.isLoading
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
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
