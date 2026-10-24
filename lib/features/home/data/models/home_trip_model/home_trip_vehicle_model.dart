import 'package:equatable/equatable.dart';
import 'package:isnad_worker/features/home/domain/enums/vehicle_category_enum.dart';

class HomeTripVehicleModel extends Equatable {
  final String id;
  final String? plateNumber;
  final VehicleCategory category;
  final String? make;
  final String? model;
  final int? modelYear;
  final int? seatingCapacity;

  const HomeTripVehicleModel({
    required this.id,
    this.plateNumber,
    this.category = VehicleCategory.other,
    this.make,
    this.model,
    this.modelYear,
    this.seatingCapacity,
  });

  factory HomeTripVehicleModel.fromJson(Map<String, dynamic> json) =>
      HomeTripVehicleModel(
        id: json['id'] as String? ?? '',
        plateNumber: json['plateNumber'] as String?,
        category: VehicleCategoryX.fromValue(json['category'] as String?),
        make: json['make'] as String?,
        model: json['model'] as String?,
        modelYear: json['modelYear'] as int?,
        seatingCapacity: json['seatingCapacity'] as int?,
      );

  @override
  List<Object?> get props => [
    id,
    plateNumber,
    category,
    make,
    model,
    modelYear,
    seatingCapacity,
  ];
}
