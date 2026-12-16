import 'package:exam_app_elevate/Config/Di/di.dart';
import 'package:exam_app_elevate/core/app_rotutes_manager.dart/app_routes.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/utils/validators.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_intent.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_states.dart';
import 'package:exam_app_elevate/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:exam_app_elevate/features/profile/presentation/widgets/logout_confirmation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.profile)),
      body: BlocProvider<ProfileViewModel>(
        create: (_) =>
            getIt<ProfileViewModel>()..handleIntent(GetProfileDataIntent()),

        child: BlocConsumer<ProfileViewModel, ProfileStates>(
          listenWhen: (previous, current) {
            return previous.logout.isLoading && !current.logout.isLoading;
          },
          listener: (context, state) {
            if (state.logout.errMsg != null) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.logout.errMsg!)));
            } else {
              Navigator.of(context).pushReplacementNamed(AppRoutes.signIn);
            }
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
              return const Center(child: Text('No profile data'));
            }

            return Form(
              key: formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  ProfileAvatar(),
                  const SizedBox(height: 30),

                  TextFormField(
                    initialValue: profile.username,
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
                          initialValue: profile.firstName,
                          decoration: const InputDecoration(
                            labelText: AppStrings.firstName,
                          ),
                          validator: AppValidators.firstName,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: TextFormField(
                          initialValue: profile.lastName,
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
                    initialValue: profile.email,
                    decoration: const InputDecoration(
                      labelText: AppStrings.email,
                    ),
                    validator: AppValidators.email,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    initialValue: '⁎⁎⁎⁎⁎⁎⁎⁎',
                    decoration: InputDecoration(labelText: AppStrings.password),
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    initialValue: profile.phone,
                    decoration: const InputDecoration(
                      labelText: AppStrings.phone,
                    ),
                    validator: AppValidators.egyptianPhone,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text(AppStrings.updateProfile),
                  ),
                  const SizedBox(height: 10),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 190, 115, 1),
                    ),
                    onPressed: state.logout.isLoading
                        ? null
                        : () async {
                            final bool? shouldLogout = await showDialog<bool>(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => const LogoutConfirmationDialog(),
                            );

                            if (shouldLogout == true && context.mounted) {
                              context.read<ProfileViewModel>().handleIntent(
                                LogoutIntent(),
                              );
                            }
                          },
                    child: state.logout.isLoading
                        ? Center(
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Theme.of(context).colorScheme.onPrimary,
                                strokeWidth: 2,
                              ),
                            ),
                          )
                        : Text(AppStrings.logout),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
