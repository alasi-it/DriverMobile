import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';

class SingleChoiceFilterWidget<T> extends StatefulWidget {
  const SingleChoiceFilterWidget({
    super.key,
    required this.title,
    required this.options,
    required this.labelBuilder,
    required this.onChanged,
    this.initialSelected,
    this.pageSize,
  });

  final String title;
  final List<T> options;
  final String Function(T option) labelBuilder;
  final ValueChanged<T?> onChanged;
  final T? initialSelected;

  /// When set, only this many options are rendered at a time, with a
  /// "show more" toggle revealing another [pageSize] options on each tap.
  final int? pageSize;

  @override
  State<SingleChoiceFilterWidget<T>> createState() =>
      _SingleChoiceFilterWidgetState<T>();
}

class _SingleChoiceFilterWidgetState<T>
    extends State<SingleChoiceFilterWidget<T>> {
  T? _selected;
  late int _visibleCount;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialSelected;
    _visibleCount = widget.pageSize ?? widget.options.length;
    _revealSelectedOption();
  }

  void _revealSelectedOption() {
    final selected = _selected;
    if (selected == null) return;
    final index = widget.options.indexOf(selected);
    if (index >= _visibleCount) {
      _visibleCount = index + 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final visibleOptions = widget.options.take(_visibleCount).toList();
    final hasMore = _visibleCount < widget.options.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: AppTextStyles.font14Bold),
        SizedBox(height: 16.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: visibleOptions.map((option) {
            final isSelected = _selected == option;

            return GestureDetector(
              onTap: () {
                setState(() {
                  // 👇 لو ضغط على نفس الاختيار → يلغي
                  if (_selected == option) {
                    _selected = null;
                  } else {
                    _selected = option;
                  }
                });

                widget.onChanged(_selected);
              },
              child: AppContainer(
                boxShadow: [],
                padding: EdgeInsets.symmetric(
                  horizontal: isSelected ? 12.w : 8.w,
                  vertical: 4.h,
                ),
                color: isSelected
                    ? AppColors.primarySurface
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                  width: 1.5.w,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isSelected) ...[
                      Icon(Icons.check, size: 14.sp, color: AppColors.primary),
                      SizedBox(width: 8.w),
                    ],
                    Text(
                      widget.labelBuilder(option),
                      style: AppTextStyles.font13Medium.copyWith(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.typographyBody,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        if (hasMore) ...[
          SizedBox(height: 8.h),
          GestureDetector(
            onTap: () {
              setState(() {
                _visibleCount = (_visibleCount + widget.pageSize!).clamp(
                  0,
                  widget.options.length,
                );
              });
            },
            child: Text(
              'filter.show_more'.tr(),
              style: AppTextStyles.font13Medium.copyWith(
                color: AppColors.primary,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
