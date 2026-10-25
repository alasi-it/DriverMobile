part of 'faq_cubit.dart';

@immutable
sealed class FaqState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class FaqLoading extends FaqState {}

final class FaqLoaded extends FaqState {
  final List<FaqModel> faqs;

  FaqLoaded(this.faqs);

  @override
  List<Object?> get props => [faqs];
}

final class FaqError extends FaqState {
  final String message;

  FaqError(this.message);

  @override
  List<Object?> get props => [message];
}
