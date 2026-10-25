part of 'policies_cubit.dart';

@immutable
sealed class PoliciesState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class PoliciesLoading extends PoliciesState {}

final class PoliciesLoaded extends PoliciesState {
  final PrivacyPolicyModel policy;

  PoliciesLoaded(this.policy);

  @override
  List<Object?> get props => [policy];
}

final class PoliciesError extends PoliciesState {
  final String message;

  PoliciesError(this.message);

  @override
  List<Object?> get props => [message];
}
