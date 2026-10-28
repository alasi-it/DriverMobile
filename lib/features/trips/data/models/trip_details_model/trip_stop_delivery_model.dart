import 'package:equatable/equatable.dart';

/// `delivery` of a trip stop: how the stop was confirmed once delivered.
class TripStopDeliveryModel extends Equatable {
  final DateTime? deliveredAt;
  final String? notes;
  final DateTime? otpVerifiedAt;

  /// File ids of the photo-proof uploads, empty for OTP stops.
  final List<String> proofFileIds;

  const TripStopDeliveryModel({
    this.deliveredAt,
    this.notes,
    this.otpVerifiedAt,
    this.proofFileIds = const [],
  });

  factory TripStopDeliveryModel.fromJson(Map<String, dynamic> json) =>
      TripStopDeliveryModel(
        deliveredAt: _parseDate(json['deliveredAt']),
        notes: json['notes'] as String?,
        otpVerifiedAt: _parseDate(json['otpVerifiedAt']),
        proofFileIds: (json['proofFiles'] as List? ?? [])
            .map((e) => (e as Map<String, dynamic>)['fileId'] as String? ?? '')
            .where((id) => id.isNotEmpty)
            .toList(),
      );

  bool get otpVerified => otpVerifiedAt != null;

  static DateTime? _parseDate(dynamic value) =>
      value == null ? null : DateTime.tryParse(value as String);

  @override
  List<Object?> get props => [deliveredAt, notes, otpVerifiedAt, proofFileIds];
}
