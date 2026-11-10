/// Values match the API's `tripType` field exactly.
enum HomeTripType { singleDrop, multiDrop }

extension HomeTripTypeX on HomeTripType {
  static HomeTripType fromValue(String? value) =>
      HomeTripType.values.asNameMap()[value] ?? HomeTripType.singleDrop;

  /// Value of the API's `TripType` query parameter (`TripType` enum).
  int get queryValue {
    switch (this) {
      case HomeTripType.singleDrop:
        return 1;
      case HomeTripType.multiDrop:
        return 2;
    }
  }

  String get labelKey {
    switch (this) {
      case HomeTripType.singleDrop:
        return 'home.trip_card.trip_type.single_drop';
      case HomeTripType.multiDrop:
        return 'home.trip_card.trip_type.multi_drop';
    }
  }
}
