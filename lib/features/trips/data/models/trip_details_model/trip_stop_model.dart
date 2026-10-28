import 'package:equatable/equatable.dart';
import 'package:isnad_worker/core/utils/enums/pod_method_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_request_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_stop_status_enum.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_delivery_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_location_model.dart';

/// One item of `stops` in `GET /logistics/driver-app/trips/{id}`.
class TripStopModel extends Equatable {
  final int sequence;
  final String transportationRequestId;
  final String requestNumber;
  final TripRequestType requestType;
  final int numberOfPassengers;
  final TripStopLocationModel? pickup;
  final TripStopLocationModel? destination;
  final String? specialInstructions;
  final TripStopStatus status;
  final PodMethod podMethod;
  final bool isCancellationPending;
  final bool canSendOtp;
  final bool canConfirmDelivery;
  final String? confirmDeliveryBlocker;
  final bool canRequestCancellation;
  final String? cancellationBlocker;
  final TripStopDeliveryModel? delivery;

  const TripStopModel({
    required this.sequence,
    required this.transportationRequestId,
    required this.requestNumber,
    required this.requestType,
    required this.status,
    this.numberOfPassengers = 0,
    this.pickup,
    this.destination,
    this.specialInstructions,
    this.podMethod = PodMethod.otpVerification,
    this.isCancellationPending = false,
    this.canSendOtp = false,
    this.canConfirmDelivery = false,
    this.confirmDeliveryBlocker,
    this.canRequestCancellation = false,
    this.cancellationBlocker,
    this.delivery,
  });

  factory TripStopModel.fromJson(Map<String, dynamic> json) => TripStopModel(
    sequence: json['sequence'] as int? ?? 0,
    transportationRequestId: json['transportationRequestId'] as String? ?? '',
    requestNumber: json['requestNumber'] as String? ?? '',
    requestType: TripRequestTypeX.fromValue(json['requestType'] as String?),
    status: TripStopStatusX.fromValue(json['status'] as String?),
    numberOfPassengers: json['numberOfPassengers'] as int? ?? 0,
    pickup: json['pickup'] == null
        ? null
        : TripStopLocationModel.fromJson(json['pickup']),
    destination: json['destination'] == null
        ? null
        : TripStopLocationModel.fromJson(json['destination']),
    specialInstructions: json['specialInstructions'] as String?,
    podMethod: PodMethodX.fromValue(json['podMethod'] as String?),
    isCancellationPending: json['isCancellationPending'] as bool? ?? false,
    canSendOtp: json['canSendOtp'] as bool? ?? false,
    canConfirmDelivery: json['canConfirmDelivery'] as bool? ?? false,
    confirmDeliveryBlocker: json['confirmDeliveryBlocker'] as String?,
    canRequestCancellation: json['canRequestCancellation'] as bool? ?? false,
    cancellationBlocker: json['cancellationBlocker'] as String?,
    delivery: json['delivery'] == null
        ? null
        : TripStopDeliveryModel.fromJson(json['delivery']),
  );

  /// OTP stops are gated by [canSendOtp], photo-proof stops by
  /// [canConfirmDelivery].
  bool get canStartDelivery {
    switch (podMethod) {
      case PodMethod.otpVerification:
        return canSendOtp;
      case PodMethod.photoProof:
        return canConfirmDelivery;
    }
  }

  @override
  List<Object?> get props => [
    sequence,
    transportationRequestId,
    requestNumber,
    requestType,
    numberOfPassengers,
    pickup,
    destination,
    specialInstructions,
    status,
    podMethod,
    isCancellationPending,
    canSendOtp,
    canConfirmDelivery,
    confirmDeliveryBlocker,
    canRequestCancellation,
    cancellationBlocker,
    delivery,
  ];
}
