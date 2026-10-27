import 'shift.dart';
import 'vehicle.dart';

class ProfileModel {
  String? driverId;
  String? fullName;
  String? profilePhotoDirectoryId;
  String? profilePhotoFileId;
  String? mobileNumber;
  String? email;
  String? branchName;
  String? status;
  String? licenseNumber;
  String? licenseExpiryDate;
  String? licenseStatus;
  Shift? shift;
  Vehicle? vehicle;
  String? userName;
  String? imageUrl;

  ProfileModel({
    this.driverId,
    this.fullName,
    this.profilePhotoDirectoryId,
    this.profilePhotoFileId,
    this.mobileNumber,
    this.email,
    this.branchName,
    this.status,
    this.licenseNumber,
    this.licenseExpiryDate,
    this.licenseStatus,
    this.shift,
    this.vehicle,
    this.imageUrl,
    this.userName,
  });

  factory ProfileModel.fromMap(Map<String, dynamic> json) => ProfileModel(
    driverId: json['driverId'] as String?,
    fullName: json['fullName'] as String?,
    profilePhotoDirectoryId: json['profilePhotoDirectoryId'] as String?,
    profilePhotoFileId: json['profilePhotoFileId'] as String?,
    mobileNumber: json['mobileNumber'] as String?,
    email: json['email'] as String?,
    branchName: json['branchName'] as String?,
    status: json['status'] as String?,
    licenseNumber: json['licenseNumber'] as String?,
    licenseExpiryDate: json['licenseExpiryDate'] as String?,
    licenseStatus: json['licenseStatus'] as String?,
    imageUrl: json['imageUrl'] as String?,
    shift: json['shift'] == null
        ? null
        : Shift.fromJson(json['shift'] as Map<String, dynamic>),
    vehicle: _parseVehicle(json),
    userName: json['userName'] as String?,
  );

  // API splits the same vehicle across `vehicle` (status, assignedSince) and
  // `assignedVehicle` (modelYear, color, seatingCapacity), so merge both.
  static Vehicle? _parseVehicle(Map<String, dynamic> json) {
    final merged = <String, dynamic>{};
    for (final part in [json['vehicle'], json['assignedVehicle']]) {
      if (part is Map<String, dynamic>) {
        part.forEach((key, value) => merged[key] ??= value);
      }
    }
    return merged.isEmpty ? null : Vehicle.fromJson(merged);
  }

  Map<String, dynamic> toJson() => {
    'driverId': driverId,
    'fullName': fullName,
    'profilePhotoDirectoryId': profilePhotoDirectoryId,
    'profilePhotoFileId': profilePhotoFileId,
    'mobileNumber': mobileNumber,
    'email': email,
    'branchName': branchName,
    'status': status,
    'licenseNumber': licenseNumber,
    'licenseExpiryDate': licenseExpiryDate,
    'licenseStatus': licenseStatus,
    'shift': shift?.toJson(),
    'vehicle': vehicle?.toJson(),
    'userName': userName,
  };
}
