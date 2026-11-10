import 'package:flutter/material.dart';
import 'package:isnad_worker/core/style/app_colors.dart';

/// Values match the API's cancellation request `status` field exactly.
/// Unknown values fall back to [CancellationStatus.pending].
enum CancellationStatus { pending, approved, rejected }

extension CancellationStatusX on CancellationStatus {
  static CancellationStatus fromValue(String? value) =>
      CancellationStatus.values.asNameMap()[value] ??
      CancellationStatus.pending;

  String get labelKey {
    switch (this) {
      case CancellationStatus.pending:
        return 'trips.request_item.cancellation.status.pending';
      case CancellationStatus.approved:
        return 'trips.request_item.cancellation.status.approved';
      case CancellationStatus.rejected:
        return 'trips.request_item.cancellation.status.rejected';
    }
  }

  Color get color {
    switch (this) {
      case CancellationStatus.pending:
        return AppColors.warning2Color;
      case CancellationStatus.approved:
        return AppColors.successForeground;
      case CancellationStatus.rejected:
        return AppColors.errorForeground;
    }
  }
}
