import 'package:equatable/equatable.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_proof_file_model.dart';

/// `delivery` of a trip stop: how the stop was confirmed once delivered.
class TripStopDeliveryModel extends Equatable {
  final DateTime? deliveredAt;
  final String? notes;
  final DateTime? otpVerifiedAt;

  /// Photo-proof uploads, empty for OTP stops.
  final List<TripStopProofFileModel> proofFiles;

  const TripStopDeliveryModel({
    this.deliveredAt,
    this.notes,
    this.otpVerifiedAt,
    this.proofFiles = const [],
  });

  factory TripStopDeliveryModel.fromJson(Map<String, dynamic> json) =>
      TripStopDeliveryModel(
        deliveredAt: _parseDate(json['deliveredAt']),
        notes: json['notes'] as String?,
        otpVerifiedAt: _parseDate(json['otpVerifiedAt']),
        proofFiles: (json['proofFiles'] as List? ?? [])
            .map(
              (e) => TripStopProofFileModel.fromJson(e as Map<String, dynamic>),
            )
            .where((file) => file.fileId.isNotEmpty)
            .toList(),
      );

  bool get otpVerified => otpVerifiedAt != null;

  static DateTime? _parseDate(dynamic value) =>
      value == null ? null : DateTime.tryParse(value as String);

  @override
  List<Object?> get props => [deliveredAt, notes, otpVerifiedAt, proofFiles];
}
