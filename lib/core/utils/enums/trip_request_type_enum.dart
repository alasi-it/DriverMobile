/// Values of the API's `stops[].requestType` field. Only `workerTransport` is
/// known so far; anything else maps to [TripRequestType.other].
enum TripRequestType { workerTransport, other }

extension TripRequestTypeX on TripRequestType {
  static TripRequestType fromValue(String? value) =>
      TripRequestType.values.asNameMap()[value] ?? TripRequestType.other;

  String get labelKey {
    switch (this) {
      case TripRequestType.workerTransport:
        return 'trips.request_type.worker_transport';
      case TripRequestType.other:
        return 'trips.request_type.other';
    }
  }
}
