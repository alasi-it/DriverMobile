/// Values match the API's `tripType` field exactly.
enum HomeTripType { singleDrop, multiDrop }

extension HomeTripTypeX on HomeTripType {
  static HomeTripType fromValue(String? value) =>
      HomeTripType.values.asNameMap()[value] ?? HomeTripType.singleDrop;

  String get labelKey {
    switch (this) {
      case HomeTripType.singleDrop:
        return 'home.trip_card.trip_type.single_drop';
      case HomeTripType.multiDrop:
        return 'home.trip_card.trip_type.multi_drop';
    }
  }
}
