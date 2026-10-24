import 'package:flutter/material.dart';
import 'package:isnad_worker/core/style/app_colors.dart';

/// Values of the API's `stops[].status` field. Only `pending` is confirmed by
/// a sample response; unknown values fall back to [TripStopStatus.pending].
enum TripStopStatus { pending, delivered, cancelled }

extension TripStopStatusX on TripStopStatus {
  static TripStopStatus fromValue(String? value) =>
      TripStopStatus.values.asNameMap()[value] ?? TripStopStatus.pending;

  String get labelKey {
    switch (this) {
      case TripStopStatus.pending:
        return 'trips.request_item.status.unconfirmed';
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
      case TripStopStatus.delivered:
        return AppColors.successForeground;
      case TripStopStatus.cancelled:
        return AppColors.errorForeground;
    }
  }
}
