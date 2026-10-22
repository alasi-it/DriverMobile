import 'package:equatable/equatable.dart';

class LocalizedTextModel extends Equatable {
  final String ar;
  final String en;

  const LocalizedTextModel({required this.ar, required this.en});

  factory LocalizedTextModel.fromMap(Map<String, dynamic> map) =>
      LocalizedTextModel(ar: map['ar'] ?? '', en: map['en'] ?? '');

  String localized(String languageCode) => languageCode == 'ar' ? ar : en;

  @override
  List<Object?> get props => [ar, en];
}
