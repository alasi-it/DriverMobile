/// Values match the API's `vehicle.category` field exactly.
enum VehicleCategory { sedan, suv, pickup, van, bus, truck, motorcycle, other }

extension VehicleCategoryX on VehicleCategory {
  static VehicleCategory fromValue(String? value) =>
      VehicleCategory.values.asNameMap()[value] ?? VehicleCategory.other;

  String get labelKey => 'vehicle_category.$name';
}
