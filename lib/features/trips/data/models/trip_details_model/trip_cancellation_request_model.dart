import 'package:equatable/equatable.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_scope_enum.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_status_enum.dart';

/// One item of `cancellationRequests` in `GET /logistics/driver-app/trips/{id}`.
class TripCancellationRequestModel extends Equatable {
  final String id;
  final String requestNumber;
  final CancellationScope scope;

  /// The stop this request targets; null for trip-scoped requests.
  final String? transportationRequestId;
  final String reasonName;
  final String? notes;
  final CancellationStatus status;
  final String? rejectionReason;
  final DateTime? submittedAt;
  final DateTime? decidedAt;

  const TripCancellationRequestModel({
    required this.id,
    required this.requestNumber,
    required this.scope,
    required this.reasonName,
    required this.status,
    this.transportationRequestId,
    this.notes,
    this.rejectionReason,
    this.submittedAt,
    this.decidedAt,
  });

  factory TripCancellationRequestModel.fromJson(Map<String, dynamic> json) =>
      TripCancellationRequestModel(
        id: json['id'] as String? ?? '',
        requestNumber: json['requestNumber'] as String? ?? '',
        scope: CancellationScopeX.fromValue(json['scope'] as String?),
        transportationRequestId: json['transportationRequestId'] as String?,
        reasonName: json['reasonName'] as String? ?? '',
        notes: json['notes'] as String?,
        status: CancellationStatusX.fromValue(json['status'] as String?),
        rejectionReason: json['rejectionReason'] as String?,
        submittedAt: _parseDate(json['submittedAt']),
        decidedAt: _parseDate(json['decidedAt']),
      );

  static DateTime? _parseDate(dynamic value) =>
      value == null ? null : DateTime.tryParse(value as String);

  @override
  List<Object?> get props => [
    id,
    requestNumber,
    scope,
    transportationRequestId,
    reasonName,
    notes,
    status,
    rejectionReason,
    submittedAt,
    decidedAt,
  ];
}
