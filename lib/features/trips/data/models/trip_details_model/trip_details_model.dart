import 'package:equatable/equatable.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_stop_status_enum.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_vehicle_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_cancellation_request_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_model.dart';

/// `data` of `GET /logistics/driver-app/trips/{id}`.
class TripDetailsModel extends Equatable {
  final String id;
  final String tripNumber;
  final HomeTripStatus status;
  final HomeTripType tripType;
  final DateTime? scheduledStart;
  final DateTime? actualStartAt;
  final DateTime? completedAt;
  final DateTime? cancelledAt;
  final HomeTripVehicleModel? vehicle;
  final String? notes;
  final int requestCount;
  final int deliveredCount;
  final int cancelledStopCount;
  final int knownPassengerTotal;
  final bool hasUnknownPassengerCount;
  final bool canStart;
  final String? startBlocker;
  final bool canRequestTripCancellation;
  final String? tripCancellationBlocker;
  final List<TripStopModel> stops;
  final List<TripCancellationRequestModel> cancellationRequests;

  const TripDetailsModel({
    required this.id,
    required this.tripNumber,
    required this.status,
    required this.tripType,
    this.scheduledStart,
    this.actualStartAt,
    this.completedAt,
    this.cancelledAt,
    this.vehicle,
    this.notes,
    this.requestCount = 0,
    this.deliveredCount = 0,
    this.cancelledStopCount = 0,
    this.knownPassengerTotal = 0,
    this.hasUnknownPassengerCount = false,
    this.canStart = false,
    this.startBlocker,
    this.canRequestTripCancellation = false,
    this.tripCancellationBlocker,
    this.stops = const [],
    this.cancellationRequests = const [],
  });

  factory TripDetailsModel.fromJson(Map<String, dynamic> json) =>
      TripDetailsModel(
        id: json['id'] as String? ?? '',
        tripNumber: json['tripNumber'] as String? ?? '',
        status: HomeTripStatusX.fromValue(json['status'] as String?),
        tripType: HomeTripTypeX.fromValue(json['tripType'] as String?),
        scheduledStart: _parseDate(json['scheduledStart']),
        actualStartAt: _parseDate(json['actualStartAt']),
        completedAt: _parseDate(json['completedAt']),
        cancelledAt: _parseDate(json['cancelledAt']),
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
        canStart: json['canStart'] as bool? ?? false,
        startBlocker: json['startBlocker'] as String?,
        canRequestTripCancellation:
            json['canRequestTripCancellation'] as bool? ?? false,
        tripCancellationBlocker: json['tripCancellationBlocker'] as String?,
        stops: (json['stops'] as List? ?? [])
            .map((e) => TripStopModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        cancellationRequests: (json['cancellationRequests'] as List? ?? [])
            .map(
              (e) => TripCancellationRequestModel.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      );

  /// False when every stop is cancelled, so there is nothing left to start.
  bool get hasActiveStops =>
      stops.any((stop) => stop.status != TripStopStatus.cancelled);

  /// Whole-trip cancellation is offered only on single-drop trips the API
  /// allows it for; multi-drop trips are cancelled stop by stop.
  bool get canCancelTrip =>
      tripType == HomeTripType.singleDrop && canRequestTripCancellation;

  /// Latest cancellation request submitted for the stop with
  /// [transportationRequestId], or null when it has none.
  TripCancellationRequestModel? cancellationRequestFor(
    String transportationRequestId,
  ) {
    final requests = cancellationRequests.where(
      (request) => request.transportationRequestId == transportationRequestId,
    );
    if (requests.isEmpty) return null;
    return requests.reduce(
      (a, b) => (b.submittedAt?.isAfter(a.submittedAt ?? DateTime(0)) ?? false)
          ? b
          : a,
    );
  }

  static DateTime? _parseDate(dynamic value) =>
      value == null ? null : DateTime.tryParse(value as String);

  @override
  List<Object?> get props => [
    id,
    tripNumber,
    status,
    tripType,
    scheduledStart,
    actualStartAt,
    completedAt,
    cancelledAt,
    vehicle,
    notes,
    requestCount,
    deliveredCount,
    cancelledStopCount,
    knownPassengerTotal,
    hasUnknownPassengerCount,
    canStart,
    startBlocker,
    canRequestTripCancellation,
    tripCancellationBlocker,
    stops,
    cancellationRequests,
  ];
}
