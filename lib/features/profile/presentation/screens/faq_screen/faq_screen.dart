import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/core/utils/widgets/layout/main_expasion_tile.dart';
import 'package:isnad_worker/features/profile/data/model/faq_model.dart';
import 'package:isnad_worker/features/profile/presentation/manager/faq_cubit/faq_cubit.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FaqCubit()..getFaqs(),
      child: Scaffold(
        appBar: CustomAppBar(title: 'profile.faq'.tr()),
        body: BlocBuilder<FaqCubit, FaqState>(
          builder: (context, state) => switch (state) {
            FaqLoading() => const Center(
              child: CircularProgressIndicator.adaptive(),
            ),
            FaqError(:final message) => Center(child: Text(message)),
            FaqLoaded(:final faqs) => _FaqList(faqs: faqs),
          },
        ),
      ),
    );
  }
}

class _FaqList extends StatelessWidget {
  const _FaqList({required this.faqs});

  final List<FaqModel> faqs;

  @override
  Widget build(BuildContext context) {
    final lang = context.locale.languageCode;

    return SingleChildScrollView(
      padding: AppPadding.symmetric(),
      child: AppContainer(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final item = faqs[index];

            return MainExpansionTile(
              title: item.question.localized(lang),
              titleStyle: AppTextStyles.font14SemiBold,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 12.h, top: 4.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.answer.localized(lang),
                        style: AppTextStyles.font12Regular.copyWith(
                          color: AppColors.typographyHeading,
                          height: 1.6,
                        ),
                      ),
                      if (item.bullets.isNotEmpty) ...[
                        SizedBox(height: 8.h),
                        ...item.bullets.map(
                          (bullet) => Padding(
                            padding: EdgeInsets.only(bottom: 6.h),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 6.w,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 6.h),
                                  child: Container(
                                    width: 4.w,
                                    height: 4.h,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.primaryTextStrong,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    bullet.localized(lang),
                                    style: AppTextStyles.font12Regular.copyWith(
                                      color: AppColors.typographyHeading,
                                      height: 1.6,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            );
          },
          separatorBuilder: (context, index) => Column(
            children: [
              8.verticalSpace,
              Divider(height: 1.h, color: AppColors.divider),
              8.verticalSpace,
            ],
          ),
          itemCount: faqs.length,
        ),
      ),
    );
  }
}
