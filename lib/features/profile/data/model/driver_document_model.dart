import 'package:equatable/equatable.dart';

class DriverDocumentModel extends Equatable {
  final String? directoryId;
  final List<DriverDocumentFileModel> files;

  const DriverDocumentModel({this.directoryId, this.files = const []});

  factory DriverDocumentModel.fromMap(Map<String, dynamic> map) =>
      DriverDocumentModel(
        directoryId: map['directoryId'] as String?,
        files: (map['files'] as List? ?? [])
            .map((e) => DriverDocumentFileModel.fromMap(e))
            .toList(),
      );

  @override
  List<Object?> get props => [directoryId, files];
}

class DriverDocumentFileModel extends Equatable {
  final String? id;
  final String? name;
  final String? mimeType;
  final int? size;

  const DriverDocumentFileModel({this.id, this.name, this.mimeType, this.size});

  factory DriverDocumentFileModel.fromMap(Map<String, dynamic> map) =>
      DriverDocumentFileModel(
        id: map['id'] as String?,
        name: map['name'] as String?,
        mimeType: map['mimeType'] as String?,
        size: map['size'] as int?,
      );

  @override
  List<Object?> get props => [id, name, mimeType, size];
}
