import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/utils/validators.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_intent.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key, required this.viewModel});

  final ProfileViewModel viewModel;

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.changePassword)),
      body: BlocProvider.value(
        value: widget.viewModel,
        child: BlocConsumer<ProfileViewModel, ProfileStates>(
          listenWhen: (previous, current) {
            return previous.changePassword.isLoading &&
                !current.changePassword.isLoading;
          },
          listener: (context, state) {
            final errorMessage = state.changePassword.errMsg;
            if (errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(errorMessage)),
              );
              return;
            }

            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(AppStrings.passwordUpdatedSuccessfully),
              ),
            );
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(15.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _currentPasswordController,
                      decoration: InputDecoration(
                        labelText: AppStrings.currentPassword,
                      ),
                      obscureText: true,
                      validator: AppValidators.password,
                    ),
                    const SizedBox(height: 20.0),
                    TextFormField(
                      controller: _newPasswordController,
                      decoration: InputDecoration(
                        labelText: AppStrings.newPassword,
                      ),
                      obscureText: true,
                      validator: AppValidators.password,
                    ),
                    const SizedBox(height: 20.0),
                    TextFormField(
                      controller: _confirmPasswordController,
                      decoration: InputDecoration(
                        labelText: AppStrings.confirmNewPassword,
                      ),
                      obscureText: true,
                      validator: (value) => AppValidators.confirmPassword(
                        value,
                        _newPasswordController.text,
                      ),
                    ),
                    const SizedBox(height: 20.0),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          context.read<ProfileViewModel>().handleIntent(
                            ChangePasswordIntent(
                              ChangePasswordRequestModel(
                                oldPassword: _currentPasswordController.text,
                                password: _newPasswordController.text,
                                rePassword: _confirmPasswordController.text,
                              ),
                            ),
                          );
                        }
                      },
                      child: state.changePassword.isLoading
                          ? Center(
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimary,
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          : Text(AppStrings.changePassword),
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
