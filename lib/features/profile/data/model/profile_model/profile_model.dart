import 'shift.dart';
import 'vehicle.dart';

class ProfileModel {
  String? driverId;
  String? fullName;
  String? profilePhotoDirectoryId;
  String? mobileNumber;
  String? branchName;
  String? status;
  String? licenseNumber;
  String? licenseExpiryDate;
  String? licenseStatus;
  Shift? shift;
  Vehicle? vehicle;
  String? userName;

  ProfileModel({
    this.driverId,
    this.fullName,
    this.profilePhotoDirectoryId,
    this.mobileNumber,
    this.branchName,
    this.status,
    this.licenseNumber,
    this.licenseExpiryDate,
    this.licenseStatus,
    this.shift,
    this.vehicle,
    this.userName,
  });

  factory ProfileModel.fromMap(Map<String, dynamic> json) => ProfileModel(
    driverId: json['driverId'] as String?,
    fullName: json['fullName'] as String?,
    profilePhotoDirectoryId: json['profilePhotoDirectoryId'] as String?,
    mobileNumber: json['mobileNumber'] as String?,
    branchName: json['branchName'] as String?,
    status: json['status'] as String?,
    licenseNumber: json['licenseNumber'] as String?,
    licenseExpiryDate: json['licenseExpiryDate'] as String?,
    licenseStatus: json['licenseStatus'] as String?,
    shift: json['shift'] == null
        ? null
        : Shift.fromJson(json['shift'] as Map<String, dynamic>),
    vehicle: json['vehicle'] == null
        ? null
        : Vehicle.fromJson(json['vehicle'] as Map<String, dynamic>),
    userName: json['userName'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'driverId': driverId,
    'fullName': fullName,
    'profilePhotoDirectoryId': profilePhotoDirectoryId,
    'mobileNumber': mobileNumber,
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
