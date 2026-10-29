import 'package:equatable/equatable.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_type_enum.dart';

/// Selection of the trips filter sheet; a `null` field matches any value.
class TripsFilterModel extends Equatable {
  final HomeTripStatus? status;
  final HomeTripType? tripType;

  const TripsFilterModel({this.status, this.tripType});

  bool get isEmpty => status == null && tripType == null;

  @override
  List<Object?> get props => [status, tripType];
}
