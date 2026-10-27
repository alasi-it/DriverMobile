import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/routing/app_navigator.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/helper/app_toast.dart';
import 'package:isnad_worker/core/utils/validators/app_validators.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/core/utils/widgets/fields/custom_field_text.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_bottom_navigation_bar.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/features/auth/presentation/manager/auth_cubit.dart';
import 'package:isnad_worker/features/auth/presentation/screens/login_phone_screen.dart';
import 'package:isnad_worker/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

/// Shown instead of home while the token's `isFirstLogin` claim is true.
class FirstLoginPasswordScreen extends StatefulWidget {
  const FirstLoginPasswordScreen({super.key});

  @override
  State<FirstLoginPasswordScreen> createState() =>
      _FirstLoginPasswordScreenState();
}

class _FirstLoginPasswordScreenState extends State<FirstLoginPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool obscureNewPassword = true;
  bool obscureConfirmPassword = true;

  void toggleNewPassword() {
    setState(() {
      obscureNewPassword = !obscureNewPassword;
    });
  }

  void toggleConfirmPassword() {
    setState(() {
      obscureConfirmPassword = !obscureConfirmPassword;
    });
  }

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return PopScope(
          canPop: false,
          child: Scaffold(
            appBar: CustomAppBar(title: 'profile.set_password'.tr()),
            bottomNavigationBar: AppBottomActionBar(
              child: CustomButton(
                title: 'profile.set_password'.tr(),
                loading: state is FirstLoginResetPasswordLoadingState,
                onTap: () {
                  FocusScope.of(context).unfocus();
                  if (formKey.currentState!.validate()) {
                    context.read<ProfileCubit>().firstLoginResetPassword(
                      newPassword: _newPasswordController.text,
                      confirmNewPassword: _confirmPasswordController.text,
                    );
                  }
                },
              ),
            ),
            body: SingleChildScrollView(
              padding: AppPadding.symmetric(),
              child: Form(
                key: formKey,
                child: Column(
                  spacing: 16.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'profile.first_login_password_hint'.tr(),
                      style: AppTextStyles.font14Regular.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                    CustomFieldText(
                      keyboardType: TextInputType.visiblePassword,
                      controller: _newPasswordController,
                      isPassword: true,
                      obscurePassword: obscureNewPassword,
                      onTogglePassword: toggleNewPassword,
                      validator: (value) => AppValidators.password(value),
                      helperText: 'profile.new_password'.tr(),
                      hintText: 'profile.new_password'.tr(),
                      title: 'profile.new_password'.tr(),
                    ),
                    CustomFieldText(
                      keyboardType: TextInputType.visiblePassword,
                      controller: _confirmPasswordController,
                      isPassword: true,
                      obscurePassword: obscureConfirmPassword,
                      onTogglePassword: toggleConfirmPassword,
                      validator: (value) => AppValidators.passwordIdentical(
                        value,
                        _newPasswordController.text,
                      ),
                      helperText: 'profile.confirm_new_password'.tr(),
                      labelText: 'profile.confirm_new_password'.tr(),
                      title: 'profile.confirm_new_password'.tr(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
      listener: (BuildContext context, ProfileState state) async {
        if (state is FirstLoginResetPasswordErrorState) {
          AppToast.error(state.errorMessage);
        }
        if (state is FirstLoginResetPasswordSuccessState) {
          AppToast.success('profile.password_set_successfully'.tr());
          // The stored token still carries isFirstLogin=true, so log in again
          // to get a fresh one.
          await context.read<AuthCubit>().logout();
          AppNavigator.remove(const LoginPhoneScreen());
        }
      },
    );
  }
}
