class Shift {
  String? id;
  String? name;
  String? startTime;
  String? endTime;
  String? workingDays;
  bool? isActive;
  bool? isOvernight;

  Shift({
    this.id,
    this.name,
    this.startTime,
    this.endTime,
    this.workingDays,
    this.isActive,
    this.isOvernight,
  });

  factory Shift.fromJson(Map<String, dynamic> json) => Shift(
    id: json['id'] as String?,
    name: json['name'] as String?,
    startTime: json['startTime'] as String?,
    endTime: json['endTime'] as String?,
    workingDays: json['workingDays'] as String?,
    isActive: json['isActive'] as bool?,
    isOvernight: json['isOvernight'] as bool?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'startTime': startTime,
    'endTime': endTime,
    'workingDays': workingDays,
    'isActive': isActive,
    'isOvernight': isOvernight,
  };
}
