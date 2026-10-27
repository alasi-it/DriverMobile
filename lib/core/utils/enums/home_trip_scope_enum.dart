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
}
