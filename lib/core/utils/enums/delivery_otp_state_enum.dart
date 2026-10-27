/// Values match the API's `DeliveryOtpState` exactly. Unknown values fall
/// back to [DeliveryOtpState.notSent].
enum DeliveryOtpState { notSent, active, expired, locked, verified }

extension DeliveryOtpStateX on DeliveryOtpState {
  static DeliveryOtpState fromValue(String? value) =>
      DeliveryOtpState.values.asNameMap()[value] ?? DeliveryOtpState.notSent;
}
