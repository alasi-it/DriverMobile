import 'package:flutter/material.dart';
import 'package:isnad_worker/core/style/app_colors.dart';

/// Values match the API's `status` field exactly.
enum HomeTripStatus {
  assigned,
  inProgress,
  completed,
  partiallyCompleted,
  cancelled,
}

extension HomeTripStatusX on HomeTripStatus {
  static HomeTripStatus fromValue(String? value) =>
      HomeTripStatus.values.asNameMap()[value] ?? HomeTripStatus.assigned;

  String get labelKey {
    switch (this) {
      case HomeTripStatus.assigned:
        return 'home.trip_card.status.assigned';
      case HomeTripStatus.inProgress:
        return 'home.trip_card.status.in_progress';
      case HomeTripStatus.completed:
        return 'home.trip_card.status.completed';
      case HomeTripStatus.partiallyCompleted:
        return 'home.trip_card.status.partially_completed';
      case HomeTripStatus.cancelled:
        return 'home.trip_card.status.cancelled';
    }
  }

  Color get color {
    switch (this) {
      case HomeTripStatus.assigned:
        return AppColors.tripStatusAssigned;
      case HomeTripStatus.inProgress:
        return AppColors.tripStatusInProgress;
      case HomeTripStatus.completed:
        return AppColors.green600;
      case HomeTripStatus.partiallyCompleted:
        return AppColors.warningColor;
      case HomeTripStatus.cancelled:
        return AppColors.errorForeground;
    }
  }
}
