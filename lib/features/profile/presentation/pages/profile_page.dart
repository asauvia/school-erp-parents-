import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/parent_avatar.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../auth/presentation/bloc/auth_cubit.dart';
import '../bloc/profile_cubit.dart';
import '../../../settings/presentation/bloc/theme_cubit.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthCubit>().state;
    if (authState is Authenticated) {
      _addressController.text = authState.user.address;
    }
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  void _onSaveAddress() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<ProfileCubit>().updateAddress(
            _addressController.text.trim(),
            onSuccess: (updatedUser) {
              context.showSnackBar('Address updated successfully.');
              // Force AuthCubit to refresh its state with new user cache
              context.read<AuthCubit>().checkAuthentication();
            },
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, authState) {
          if (authState is Authenticated) {
            final parent = authState.user;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.md),
                  ParentAvatar(
                    imageUrl: parent.profileImage,
                    name: parent.name,
                    radius: 50,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(parent.name, style: AppTextStyles.h2),
                  Text(parent.email, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondaryLight)),
                  const SizedBox(height: AppSpacing.xl),

                  // Profile details card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ACCOUNT DETAILS',
                            style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary, letterSpacing: 1.1),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.phone_outlined),
                            title: const Text('Phone Number'),
                            subtitle: Text(parent.phone),
                          ),
                          const Divider(),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.token_outlined),
                            title: const Text('Access Level'),
                            subtitle: const Text('Parent/Guardian account'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Edit Address card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'UPDATE ADDRESS',
                              style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary, letterSpacing: 1.1),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            TextFormField(
                              controller: _addressController,
                              maxLines: 2,
                              decoration: const InputDecoration(
                                labelText: 'Residential Address',
                                alignLabelWithHint: true,
                              ),
                              validator: (val) => Validators.validateRequired(val, 'Address'),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            SizedBox(
                              width: double.infinity,
                              child: BlocBuilder<ProfileCubit, ProfileState>(
                                builder: (context, profState) {
                                  final isUpdating = profState is ProfileUpdating;

                                  return ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    ),
                                    onPressed: isUpdating ? null : _onSaveAddress,
                                    child: isUpdating
                                        ? const CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white))
                                        : const Text('Save Address'),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // const SizedBox(height: AppSpacing.md),

                  // Preferences Card (Themes)
                  // Card(
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(AppSpacing.md),
                  //     child: Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       children: [
                  //         Text(
                  //           'PREFERENCES',
                  //           style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary, letterSpacing: 1.1),
                  //         ),
                  //         const SizedBox(height: AppSpacing.xs),
                  //         BlocBuilder<ThemeCubit, ThemeMode>(
                  //           builder: (context, mode) {
                  //             final isDark = mode == ThemeMode.dark;

                  //             return SwitchListTile(
                  //               contentPadding: EdgeInsets.zero,
                  //               secondary: Icon(isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined),
                  //               title: const Text('Dark Theme'),
                  //               value: isDark,
                  //               onChanged: (val) {
                  //                 context.read<ThemeCubit>().toggleTheme();
                  //               },
                  //             );
                  //           },
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                
                  const SizedBox(height: AppSpacing.xl),

                  // Log Out Button
                  SizedBox(
                    width: double.infinity,
                    child: TextButton.icon(
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.error,
                        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                      ),
                      icon: const Icon(Icons.logout_rounded),
                      label: const Text('Log Out Account'),
                      onPressed: () {
                        context.read<AuthCubit>().logout();
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
        ),
      ),
    );
  }
}
