import 'package:isnad_worker/core/utils/enums/vehicle_category_enum.dart';

class Vehicle {
  String? id;
  String? plateNumber;
  VehicleCategory? category;
  String? make;
  String? model;
  int? modelYear;
  String? color;
  int? seatingCapacity;
  String? status;
  DateTime? assignedSince;

  Vehicle({
    this.id,
    this.plateNumber,
    this.category,
    this.make,
    this.model,
    this.modelYear,
    this.color,
    this.seatingCapacity,
    this.status,
    this.assignedSince,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
    id: json['id'] as String?,
    plateNumber: json['plateNumber'] as String?,
    category: json['category'] == null
        ? null
        : VehicleCategoryX.fromValue(json['category'] as String?),
    make: json['make'] as String?,
    model: json['model'] as String?,
    modelYear: json['modelYear'] as int?,
    color: json['color'] as String?,
    seatingCapacity: json['seatingCapacity'] as int?,
    status: json['status'] as String?,
    assignedSince: json['assignedSince'] == null
        ? null
        : DateTime.parse(json['assignedSince'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'plateNumber': plateNumber,
    'category': category?.name,
    'make': make,
    'model': model,
    'modelYear': modelYear,
    'color': color,
    'seatingCapacity': seatingCapacity,
    'status': status,
    'assignedSince': assignedSince?.toIso8601String(),
  };
}
