import 'package:equatable/equatable.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_scope_enum.dart';

/// One item of `GET /logistics/driver-app/cancellation-reasons`.
class CancellationReasonModel extends Equatable {
  final String id;
  final String reasonName;
  final CancellationScope scope;

  const CancellationReasonModel({
    required this.id,
    required this.reasonName,
    required this.scope,
  });

  factory CancellationReasonModel.fromJson(Map<String, dynamic> json) =>
      CancellationReasonModel(
        id: json['id'] as String? ?? '',
        reasonName: json['reasonName'] as String? ?? '',
        scope: CancellationScopeX.fromValue(json['scope'] as String?),
      );

  @override
  List<Object?> get props => [id, reasonName, scope];
}
