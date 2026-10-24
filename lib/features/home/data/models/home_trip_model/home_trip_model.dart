import 'package:equatable/equatable.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_vehicle_model.dart';
import 'package:isnad_worker/features/home/domain/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/features/home/domain/enums/home_trip_type_enum.dart';

/// One item of `GET /logistics/driver-app/trips`.
class HomeTripModel extends Equatable {
  final String id;
  final String tripNumber;
  final HomeTripStatus status;
  final HomeTripType tripType;
  final DateTime? scheduledStart;
  final String? scheduledDate;
  final String? scheduledTime;
  final HomeTripVehicleModel? vehicle;
  final String? notes;
  final int requestCount;
  final int deliveredCount;
  final int cancelledStopCount;
  final int knownPassengerTotal;
  final bool hasUnknownPassengerCount;
  final bool hasPendingCancellationRequest;
  final DateTime? actualStartAt;
  final DateTime? endedAt;

  const HomeTripModel({
    required this.id,
    required this.tripNumber,
    required this.status,
    required this.tripType,
    this.scheduledStart,
    this.scheduledDate,
    this.scheduledTime,
    this.vehicle,
    this.notes,
    this.requestCount = 0,
    this.deliveredCount = 0,
    this.cancelledStopCount = 0,
    this.knownPassengerTotal = 0,
    this.hasUnknownPassengerCount = false,
    this.hasPendingCancellationRequest = false,
    this.actualStartAt,
    this.endedAt,
  });

  factory HomeTripModel.fromJson(Map<String, dynamic> json) => HomeTripModel(
    id: json['id'] as String? ?? '',
    tripNumber: json['tripNumber'] as String? ?? '',
    status: HomeTripStatusX.fromValue(json['status'] as String?),
    tripType: HomeTripTypeX.fromValue(json['tripType'] as String?),
    scheduledStart: _parseDate(json['scheduledStart']),
    scheduledDate: json['scheduledDate'] as String?,
    scheduledTime: json['scheduledTime'] as String?,
    vehicle: json['vehicle'] == null
        ? null
        : HomeTripVehicleModel.fromJson(json['vehicle']),
    notes: json['notes'] as String?,
    requestCount: json['requestCount'] as int? ?? 0,
    deliveredCount: json['deliveredCount'] as int? ?? 0,
    cancelledStopCount: json['cancelledStopCount'] as int? ?? 0,
    knownPassengerTotal: json['knownPassengerTotal'] as int? ?? 0,
    hasUnknownPassengerCount:
        json['hasUnknownPassengerCount'] as bool? ?? false,
    hasPendingCancellationRequest:
        json['hasPendingCancellationRequest'] as bool? ?? false,
    actualStartAt: _parseDate(json['actualStartAt']),
    endedAt: _parseDate(json['endedAt']),
  );

  static DateTime? _parseDate(dynamic value) =>
      value == null ? null : DateTime.tryParse(value as String);

  @override
  List<Object?> get props => [
    id,
    tripNumber,
    status,
    tripType,
    scheduledStart,
    scheduledDate,
    scheduledTime,
    vehicle,
    notes,
    requestCount,
    deliveredCount,
    cancelledStopCount,
    knownPassengerTotal,
    hasUnknownPassengerCount,
    hasPendingCancellationRequest,
    actualStartAt,
    endedAt,
  ];
}
