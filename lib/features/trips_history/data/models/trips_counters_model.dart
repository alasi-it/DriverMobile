import 'package:equatable/equatable.dart';

/// Response of `GET /logistics/driver-app/trips/counters`.
class TripsCountersModel extends Equatable {
  final int scheduled;
  final int inProgress;
  final int completed;
  final int partiallyCompleted;
  final int cancelled;

  const TripsCountersModel({
    this.scheduled = 0,
    this.inProgress = 0,
    this.completed = 0,
    this.partiallyCompleted = 0,
    this.cancelled = 0,
  });

  factory TripsCountersModel.fromJson(Map<String, dynamic> json) =>
      TripsCountersModel(
        scheduled: json['scheduled'] as int? ?? 0,
        inProgress: json['inProgress'] as int? ?? 0,
        completed: json['completed'] as int? ?? 0,
        partiallyCompleted: json['partiallyCompleted'] as int? ?? 0,
        cancelled: json['cancelled'] as int? ?? 0,
      );

  @override
  List<Object?> get props => [
    scheduled,
    inProgress,
    completed,
    partiallyCompleted,
    cancelled,
  ];
}
