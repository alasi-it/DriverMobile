/// Values match the API's cancellation request `status` field exactly.
/// Unknown values fall back to [CancellationStatus.pending].
enum CancellationStatus { pending, approved, rejected }

extension CancellationStatusX on CancellationStatus {
  static CancellationStatus fromValue(String? value) =>
      CancellationStatus.values.asNameMap()[value] ??
      CancellationStatus.pending;
}
