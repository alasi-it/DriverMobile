import 'package:flutter/material.dart';
import 'package:isnad_worker/core/style/app_colors.dart';

/// Values match the API's `stops[].status` field (`DriverAppStopStatus`)
/// exactly. Unknown values fall back to [TripStopStatus.pending].
enum TripStopStatus { pending, inProgress, delivered, cancelled }

extension TripStopStatusX on TripStopStatus {
  static TripStopStatus fromValue(String? value) =>
      TripStopStatus.values.asNameMap()[value] ?? TripStopStatus.pending;

  String get labelKey {
    switch (this) {
      case TripStopStatus.pending:
        return 'trips.request_item.status.unconfirmed';
      case TripStopStatus.inProgress:
        return 'trips.request_item.status.in_progress';
      case TripStopStatus.delivered:
        return 'trips.request_item.status.confirmed';
      case TripStopStatus.cancelled:
        return 'trips.request_item.status.cancelled';
    }
  }

  Color get color {
    switch (this) {
      case TripStopStatus.pending:
        return AppColors.warning2Color;
      case TripStopStatus.inProgress:
        return AppColors.tripStatusInProgress;
      case TripStopStatus.delivered:
        return AppColors.successForeground;
      case TripStopStatus.cancelled:
        return AppColors.errorForeground;
    }
  }
}
