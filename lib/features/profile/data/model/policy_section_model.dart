import 'package:equatable/equatable.dart';
import 'package:isnad_worker/features/profile/data/model/localized_text_model.dart';

List<LocalizedTextModel> _texts(dynamic list) =>
    (list as List? ?? []).map((e) => LocalizedTextModel.fromMap(e)).toList();

class PrivacyPolicyModel extends Equatable {
  final LocalizedTextModel title;
  final LocalizedTextModel lastUpdated;
  final List<PolicySectionModel> sections;

  const PrivacyPolicyModel({
    required this.title,
    required this.lastUpdated,
    required this.sections,
  });

  factory PrivacyPolicyModel.fromMap(Map<String, dynamic> map) =>
      PrivacyPolicyModel(
        title: LocalizedTextModel.fromMap(map['title']),
        lastUpdated: LocalizedTextModel.fromMap(map['last_updated']),
        sections: (map['sections'] as List? ?? [])
            .map((e) => PolicySectionModel.fromMap(e))
            .toList(),
      );

  @override
  List<Object?> get props => [title, lastUpdated, sections];
}

class PolicySectionModel extends Equatable {
  final int id;
  final LocalizedTextModel title;
  final List<LocalizedTextModel> paragraphs;
  final List<PolicySubsectionModel> subsections;

  const PolicySectionModel({
    required this.id,
    required this.title,
    required this.paragraphs,
    required this.subsections,
  });

  factory PolicySectionModel.fromMap(Map<String, dynamic> map) =>
      PolicySectionModel(
        id: map['id'],
        title: LocalizedTextModel.fromMap(map['title']),
        paragraphs: _texts(map['paragraphs']),
        subsections: (map['subsections'] as List? ?? [])
            .map((e) => PolicySubsectionModel.fromMap(e))
            .toList(),
      );

  @override
  List<Object?> get props => [id, title, paragraphs, subsections];
}

class PolicySubsectionModel extends Equatable {
  final int id;
  final LocalizedTextModel title;
  final List<LocalizedTextModel> paragraphs;
  final List<PolicyBulletModel> bullets;

  const PolicySubsectionModel({
    required this.id,
    required this.title,
    required this.paragraphs,
    required this.bullets,
  });

  factory PolicySubsectionModel.fromMap(Map<String, dynamic> map) =>
      PolicySubsectionModel(
        id: map['id'],
        title: LocalizedTextModel.fromMap(map['title']),
        paragraphs: _texts(map['paragraphs']),
        bullets: (map['bullets'] as List? ?? [])
            .map((e) => PolicyBulletModel.fromMap(e))
            .toList(),
      );

  @override
  List<Object?> get props => [id, title, paragraphs, bullets];
}

class PolicyBulletModel extends Equatable {
  final LocalizedTextModel? label;
  final LocalizedTextModel text;
  final List<LocalizedTextModel> children;

  const PolicyBulletModel({
    this.label,
    required this.text,
    required this.children,
  });

  factory PolicyBulletModel.fromMap(Map<String, dynamic> map) =>
      PolicyBulletModel(
        label: map['label'] == null
            ? null
            : LocalizedTextModel.fromMap(map['label']),
        text: LocalizedTextModel.fromMap(map['text']),
        children: _texts(map['children']),
      );

  @override
  List<Object?> get props => [label, text, children];
}
