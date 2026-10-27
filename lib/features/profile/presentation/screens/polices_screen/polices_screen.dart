import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/profile/data/model/localized_text_model.dart';
import 'package:isnad_worker/features/profile/data/model/policy_section_model.dart';
import 'package:isnad_worker/features/profile/presentation/manager/policies_cubit/policies_cubit.dart';

/// Renders the privacy policy loaded from `assets/data/policies.json`
/// in the current app language.
class PoliciesScreen extends StatelessWidget {
  const PoliciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PoliciesCubit()..getPolicies(),
      child: Scaffold(
        appBar: CustomAppBar(title: 'profile.polices'.tr()),
        body: BlocBuilder<PoliciesCubit, PoliciesState>(
          builder: (context, state) {
            if (state is PoliciesLoading) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            } else if (state is PoliciesError) {
              return Center(
                child: ErrorWidgetWithMsg(
                  msg: state.message,
                  onRetry: context.read<PoliciesCubit>().getPolicies,
                ),
              );
            }
            return _PolicyBody(policy: (state as PoliciesLoaded).policy);
          },
        ),
      ),
    );
  }
}

class _PolicyBody extends StatelessWidget {
  const _PolicyBody({required this.policy});
  final PrivacyPolicyModel policy;

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.languageCode;

    return SingleChildScrollView(
      padding: AppPadding.symmetric(),
      child: AppContainer(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              policy.title.localized(locale),
              style: AppTextStyles.font20Bold.copyWith(
                color: AppColors.primaryTextStrong,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              policy.lastUpdated.localized(locale),
              style: AppTextStyles.font12Regular.copyWith(
                color: AppColors.typographySubtitle,
              ),
            ),
            for (final section in policy.sections) ...[
              SizedBox(height: 20.h),
              _PolicySection(section: section, locale: locale),
            ],
          ],
        ),
      ),
    );
  }
}

class _PolicySection extends StatelessWidget {
  const _PolicySection({required this.section, required this.locale});
  final PolicySectionModel section;
  final String locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          section.title.localized(locale),
          style: AppTextStyles.font16Bold.copyWith(
            color: AppColors.primaryTextStrong,
          ),
        ),
        _Paragraphs(paragraphs: section.paragraphs, locale: locale),
        for (final subsection in section.subsections) ...[
          SizedBox(height: 12.h),
          Text(
            subsection.title.localized(locale),
            style: AppTextStyles.font14Medium,
          ),
          _Paragraphs(paragraphs: subsection.paragraphs, locale: locale),
          for (final bullet in subsection.bullets) ...[
            SizedBox(height: 8.h),
            _BulletText(child: _bulletText(bullet)),
            for (final child in bullet.children) ...[
              SizedBox(height: 6.h),
              Padding(
                padding: EdgeInsetsDirectional.only(start: 12.w),
                child: _BulletText(
                  child: Text(
                    child.localized(locale),
                    style: AppTextStyles.font12Regular,
                  ),
                ),
              ),
            ],
          ],
        ],
      ],
    );
  }

  /// Shows the bullet's label (if any) in bold before its text.
  Widget _bulletText(PolicyBulletModel bullet) {
    return Text.rich(
      TextSpan(
        style: AppTextStyles.font12Regular,
        children: [
          if (bullet.label != null)
            TextSpan(
              text: '${bullet.label!.localized(locale)}: ',
              style: AppTextStyles.font12Bold,
            ),
          TextSpan(text: bullet.text.localized(locale)),
        ],
      ),
    );
  }
}

class _Paragraphs extends StatelessWidget {
  const _Paragraphs({required this.paragraphs, required this.locale});
  final List<LocalizedTextModel> paragraphs;
  final String locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final paragraph in paragraphs) ...[
          SizedBox(height: 8.h),
          Text(
            paragraph.localized(locale),
            style: AppTextStyles.font12Regular,
          ),
        ],
      ],
    );
  }
}

class _BulletText extends StatelessWidget {
  const _BulletText({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 6.w,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 8.h),
          child: Container(
            width: 4.w,
            height: 4.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.typographyHeading,
            ),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}
