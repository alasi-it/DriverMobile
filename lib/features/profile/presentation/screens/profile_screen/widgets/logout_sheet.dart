import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/routing/app_navigator.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/dialogs/show_app_bottom_sheet.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/features/auth/presentation/manager/auth_cubit.dart';
import 'package:isnad_worker/features/auth/presentation/screens/login_phone_screen.dart';

class LogoutSheet {
  static void show(BuildContext context) {
    showAppBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (_) => const _LogoutContent(),
    );
  }
}

class _LogoutContent extends StatelessWidget {
  const _LogoutContent();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 20.h),

            const _AnimatedLogoutImage(),
            SizedBox(height: 28.h),

            /// Title + Icon
            Text(
              "profile.logout_alert".tr(),
              style: AppTextStyles.font18Bold.copyWith(
                color: AppColors.typographyHeading,
              ),
            ),

            SizedBox(height: 28.h),

            /// Buttons
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    title: 'profile.cancel'.tr(),
                    onTap: () => Navigator.pop(context),
                    bgColor: Theme.of(context).colorScheme.surface,
                    textColor: AppColors.primary,
                    borderColor: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                    // padding: const EdgeInsets.symmetric(vertical: 6),
                    textSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: BlocConsumer<AuthCubit, AuthState>(
                    listenWhen: (_, current) => current is LogoutSuccessState,
                    listener: (context, state) {
                      Navigator.pop(context);
                      AppNavigator.remove(LoginPhoneScreen());
                    },
                    buildWhen: (previous, current) =>
                        previous is LogoutLoadingState ||
                        current is LogoutLoadingState,
                    builder: (context, state) {
                      final isLoading = state is LogoutLoadingState;
                      return CustomButton(
                        title: 'profile.logout'.tr(),
                        loading: isLoading,
                        onTap: isLoading
                            ? null
                            : () => context.read<AuthCubit>().logout(),
                        bgColor: AppColors.errorColor,
                        borderRadius: BorderRadius.circular(8),
                        // padding: const EdgeInsets.symmetric(vertical: 6),
                        textSize: 14,
                        fontWeight: FontWeight.w400,
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedLogoutImage extends StatefulWidget {
  const _AnimatedLogoutImage();

  @override
  State<_AnimatedLogoutImage> createState() => _AnimatedLogoutImageState();
}

class _AnimatedLogoutImageState extends State<_AnimatedLogoutImage>
    with TickerProviderStateMixin {
  late final AnimationController _entryController;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _scaleAnim;

  late final AnimationController _nudgeController;
  late final Animation<double> _nudgeAnim;

  @override
  void initState() {
    super.initState();

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _entryController, curve: Curves.easeOutBack),
    );

    _nudgeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    // Two nudges in the arrow's direction (always right, the image isn't
    // mirrored in RTL), then rest for the remainder of the cycle.
    _nudgeAnim = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 8.0,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 2,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 8.0,
          end: 0.0,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 2,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 5.0,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 1.5,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 5.0,
          end: 0.0,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 1.5,
      ),
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 8),
    ]).animate(_nudgeController);

    _entryController.forward().then((_) {
      if (mounted) _nudgeController.repeat();
    });
  }

  @override
  void dispose() {
    _entryController.dispose();
    _nudgeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedBuilder(
          animation: _nudgeAnim,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(_nudgeAnim.value, 0),
              child: child,
            );
          },
          child: Image.asset(AppImages.logout, height: 100.h),
        ),
      ),
    );
  }
}
