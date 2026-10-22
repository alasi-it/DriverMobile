class Vehicle {
  String? id;
  String? plateNumber;
  String? make;
  String? model;
  String? status;
  DateTime? assignedSince;

  Vehicle({
    this.id,
    this.plateNumber,
    this.make,
    this.model,
    this.status,
    this.assignedSince,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
    id: json['id'] as String?,
    plateNumber: json['plateNumber'] as String?,
    make: json['make'] as String?,
    model: json['model'] as String?,
    status: json['status'] as String?,
    assignedSince: json['assignedSince'] == null
        ? null
        : DateTime.parse(json['assignedSince'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'plateNumber': plateNumber,
    'make': make,
    'model': model,
    'status': status,
    'assignedSince': assignedSince?.toIso8601String(),
  };
}
