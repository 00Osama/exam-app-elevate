import 'package:exam_app_elevate/Config/Di/di.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/utils/validators.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/data/models/user.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_intent.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_states.dart';
import 'package:exam_app_elevate/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:exam_app_elevate/features/profile/presentation/widgets/logout_confirmation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final _formKey = GlobalKey<FormState>();

  final _usernameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController(text: '⁎⁎⁎⁎⁎⁎⁎⁎');
  final _phoneController = TextEditingController();

  late final Listenable _profileControllersListenable;

  @override
  void initState() {
    super.initState();

    _profileControllersListenable = Listenable.merge([
      _usernameController,
      _firstNameController,
      _lastNameController,
      _emailController,
      _phoneController,
    ]);
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  bool isUpdateProfileButtonEnabled(ProfileEntity profileData) {
    return _usernameController.text.trim() != profileData.username.trim() ||
        _firstNameController.text.trim() != profileData.firstName.trim() ||
        _lastNameController.text.trim() != profileData.lastName.trim() ||
        _emailController.text.trim() != profileData.email.trim() ||
        _phoneController.text.trim() != profileData.phone.trim();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.profile)),
      body: BlocProvider<ProfileViewModel>(
        create: (_) =>
            getIt<ProfileViewModel>()..handleIntent(GetProfileDataIntent()),
        child: BlocListener<ProfileViewModel, ProfileStates>(
          listenWhen: (previous, current) {
            return previous.updateProfileData.isLoading &&
                !current.updateProfileData.isLoading;
          },
          listener: (context, state) {
            final error = state.updateProfileData.errMsg;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error ?? AppStrings.profileUpdatedSuccessfully),
              ),
            );
          },
          child: BlocListener<ProfileViewModel, ProfileStates>(
            listenWhen: (previous, current) {
              return previous.logout.isLoading && !current.logout.isLoading;
            },
            listener: (context, state) {
              final error = state.logout.errMsg;
              if (error != null) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(error)));
              } else {
                Navigator.of(context).pushReplacementNamed(AppRoutes.signIn);
              }
            },
            child: BlocConsumer<ProfileViewModel, ProfileStates>(
              listenWhen: (previous, current) {
                return previous.profileData.data != current.profileData.data;
              },
              listener: (context, state) {
                final profile = state.profileData.data;

                if (profile != null) {
                  _usernameController.text = profile.username;
                  _firstNameController.text = profile.firstName;
                  _lastNameController.text = profile.lastName;
                  _emailController.text = profile.email;
                  _phoneController.text = profile.phone;
                }
              },
              buildWhen: (previous, current) {
                return previous.profileData != current.profileData;
              },
              builder: (context, state) {
                if (state.profileData.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.profileData.errMsg != null) {
                  return Center(child: Text(state.profileData.errMsg!));
                }

                final profile = state.profileData.data;

                if (profile == null) {
                  return const Center(child: Text(AppStrings.noProfileData));
                }

                return Form(
                  key: _formKey,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const ProfileAvatar(),
                      const SizedBox(height: 30),

                      TextFormField(
                        controller: _usernameController,
                        decoration: const InputDecoration(
                          labelText: AppStrings.userName,
                        ),
                        validator: AppValidators.username,
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _firstNameController,
                              decoration: const InputDecoration(
                                labelText: AppStrings.firstName,
                              ),
                              validator: AppValidators.firstName,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _lastNameController,
                              decoration: const InputDecoration(
                                labelText: AppStrings.lastName,
                              ),
                              validator: AppValidators.lastName,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: AppStrings.email,
                        ),
                        validator: AppValidators.email,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      const SizedBox(height: 10),

                      TextFormField(
                        controller: _passwordController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: AppStrings.password,
                          suffixIcon: IconButton(
                            onPressed: () {
                              Navigator.of(context).pushNamed(
                                AppRoutes.changePassword,
                                arguments: context.read<ProfileViewModel>(),
                              );
                            },
                            icon: Text(AppStrings.change),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextFormField(
                        controller: _phoneController,
                        decoration: const InputDecoration(
                          labelText: AppStrings.phone,
                        ),
                        validator: AppValidators.egyptianPhone,
                        keyboardType: TextInputType.phone,
                      ),

                      const SizedBox(height: 30),

                      AnimatedBuilder(
                        animation: _profileControllersListenable,
                        builder: (context, child) {
                          final isEnabled = isUpdateProfileButtonEnabled(
                            profile,
                          );

                          return BlocBuilder<ProfileViewModel, ProfileStates>(
                            buildWhen: (previous, current) {
                              return previous.updateProfileData.isLoading !=
                                  current.updateProfileData.isLoading;
                            },
                            builder: (context, state) {
                              final isLoading =
                                  state.updateProfileData.isLoading;

                              return ElevatedButton(
                                onPressed: isLoading || !isEnabled
                                    ? null
                                    : () {
                                        if (_formKey.currentState?.validate() ??
                                            false) {
                                          context
                                              .read<ProfileViewModel>()
                                              .handleIntent(
                                                UpdateProfileIntent(
                                                  ProfileData(
                                                    user: User(
                                                      username:
                                                          _usernameController
                                                              .text
                                                              .trim(),
                                                      firstName:
                                                          _firstNameController
                                                              .text
                                                              .trim(),
                                                      lastName:
                                                          _lastNameController
                                                              .text
                                                              .trim(),
                                                      email: _emailController
                                                          .text
                                                          .trim(),
                                                      phone: _phoneController
                                                          .text
                                                          .trim(),
                                                    ),
                                                  ),
                                                ),
                                              );
                                        }
                                      },
                                child: isLoading
                                    ? SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onPrimary,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Text(AppStrings.updateProfile),
                              );
                            },
                          );
                        },
                      ),

                      const SizedBox(height: 10),

                      BlocBuilder<ProfileViewModel, ProfileStates>(
                        buildWhen: (previous, current) {
                          return previous.logout.isLoading !=
                              current.logout.isLoading;
                        },
                        builder: (context, state) {
                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                190,
                                115,
                                1,
                              ),
                            ),
                            onPressed: state.logout.isLoading
                                ? null
                                : () async {
                                    final bool? shouldLogout =
                                        await showDialog<bool>(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (_) =>
                                              const LogoutConfirmationDialog(),
                                        );

                                    if (shouldLogout == true &&
                                        context.mounted) {
                                      context
                                          .read<ProfileViewModel>()
                                          .handleIntent(LogoutIntent());
                                    }
                                  },
                            child: state.logout.isLoading
                                ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(AppStrings.logout),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
