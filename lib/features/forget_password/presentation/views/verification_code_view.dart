import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/widgets/back_button.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_states.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/view_model/forget_password_view_model.dart';
import 'package:exam_app_elevate/features/forget_password/presentation/widgets/verification_code_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';

class VerificationCodeView extends StatefulWidget {
  const VerificationCodeView({super.key, required this.viewModel});

  final ForgetPasswordViewModel viewModel;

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
      body: BlocProvider.value(
        value: widget.viewModel,
        child: BlocListener<ForgetPasswordViewModel, ForgetPasswordState>(
          listenWhen: (previous, current) =>
              (previous.verifyOtpState.isLoading &&
                  !current.verifyOtpState.isLoading) ||
              previous.verifyOtpState.errMsg != current.verifyOtpState.errMsg,
          listener: (context, state) {
            if (state.verifyOtpState.errMsg != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.verifyOtpState.errMsg!)),
              );
              return;
            }

            Navigator.of(
              context,
            ).pushNamed(AppRoutes.resetPassword, arguments: widget.viewModel);
          },
          child: SafeArea(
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
                      onChanged: (value) => code = value,
                    ),
                  ),
                  const SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child:
                        BlocBuilder<
                          ForgetPasswordViewModel,
                          ForgetPasswordState
                        >(
                          builder: (context, state) {
                            return SizedBox(
                              width: double.infinity,
                              child: Column(
                                children: [
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 12,
                                      ),
                                    ),
                                    onPressed: () {
                                      // TODO: add resend code functionality
                                    },

                                    child: state.verifyOtpState.isLoading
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
                                  const SizedBox(height: 16),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 12,
                                      ),
                                    ),
                                    onPressed: state.verifyOtpState.isLoading
                                        ? null
                                        : () {},
                                    child: state.verifyOtpState.isLoading
                                        ? const SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                        : const Text(
                                            AppStrings.resendCodeButton,
                                          ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
