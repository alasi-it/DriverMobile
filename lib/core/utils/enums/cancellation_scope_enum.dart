/// Values of the API's cancellation `scope` field: whether a whole trip or a
/// single transportation request (trip stop) is being cancelled. Unknown
/// values fall back to [CancellationScope.transportationRequest].
enum CancellationScope { trip, transportationRequest }

extension CancellationScopeX on CancellationScope {
  static CancellationScope fromValue(String? value) =>
      CancellationScope.values.asNameMap()[value] ??
      CancellationScope.transportationRequest;
}
