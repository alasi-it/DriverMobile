import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';

/// Values of the API's `Scope` query parameter (`TripListScope`), which
/// expects them in PascalCase.
enum HomeTripScope { active, history }

extension HomeTripScopeX on HomeTripScope {
  String get queryValue {
    switch (this) {
      case HomeTripScope.active:
        return 'Active';
      case HomeTripScope.history:
        return 'History';
    }
  }

  /// Statuses a trip can have under this scope, offered by the trips filter.
  List<HomeTripStatus> get statuses {
    switch (this) {
      case HomeTripScope.active:
        return const [HomeTripStatus.inProgress, HomeTripStatus.assigned];
      case HomeTripScope.history:
        return const [
          HomeTripStatus.completed,
          HomeTripStatus.partiallyCompleted,
          HomeTripStatus.cancelled,
        ];
    }
  }
}
