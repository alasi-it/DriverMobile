import 'package:equatable/equatable.dart';
import 'package:isnad_worker/features/profile/data/model/localized_text_model.dart';

class FaqModel extends Equatable {
  final int id;
  final LocalizedTextModel question;
  final LocalizedTextModel answer;
  final List<LocalizedTextModel> bullets;

  const FaqModel({
    required this.id,
    required this.question,
    required this.answer,
    required this.bullets,
  });

  factory FaqModel.fromMap(Map<String, dynamic> map) => FaqModel(
    id: map['id'],
    question: LocalizedTextModel.fromMap(map['question']),
    answer: LocalizedTextModel.fromMap(map['answer']),
    bullets: (map['bullets'] as List? ?? [])
        .map((e) => LocalizedTextModel.fromMap(e))
        .toList(),
  );

  @override
  List<Object?> get props => [id, question, answer, bullets];
}
