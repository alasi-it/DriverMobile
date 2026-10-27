import 'package:flutter/material.dart';
import 'package:isnad_worker/core/style/app_colors.dart';

/// Values of the API's `stops[].podMethod` field (proof of delivery). Unknown
/// values fall back to [PodMethod.otpVerification].
enum PodMethod { otpVerification, photoProof }

extension PodMethodX on PodMethod {
  static PodMethod fromValue(String? value) =>
      PodMethod.values.asNameMap()[value] ?? PodMethod.otpVerification;

  String get badgeLabelKey {
    switch (this) {
      case PodMethod.otpVerification:
        return 'trips.delivery_sheet.otp_badge';
      case PodMethod.photoProof:
        return 'trips.delivery_sheet.photo_badge';
    }
  }

  Color get badgeColor {
    switch (this) {
      case PodMethod.otpVerification:
        return AppColors.otpColor;
      case PodMethod.photoProof:
        return AppColors.primary500;
    }
  }
}
