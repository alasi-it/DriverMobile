import 'package:equatable/equatable.dart';

/// `pickup` / `destination` of a trip stop.
class TripStopLocationModel extends Equatable {
  final String? locationName;
  final String? address;
  final String? contactNumber;

  const TripStopLocationModel({
    this.locationName,
    this.address,
    this.contactNumber,
  });

  factory TripStopLocationModel.fromJson(Map<String, dynamic> json) =>
      TripStopLocationModel(
        locationName: json['locationName'] as String?,
        address: json['address'] as String?,
        contactNumber: json['contactNumber'] as String?,
      );

  @override
  List<Object?> get props => [locationName, address, contactNumber];
}
