class Shift {
  String? id;
  String? name;
  String? startTime;
  String? endTime;
  List<String>? workingDays;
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
    workingDays: _parseWorkingDays(json['workingDays']),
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

  // API returns workingDays as a comma-separated string, e.g. "saturday, sunday"
  static List<String>? _parseWorkingDays(dynamic value) {
    if (value is List) return value.map((e) => e.toString()).toList();
    if (value is String) {
      return value
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }
    return null;
  }
}
