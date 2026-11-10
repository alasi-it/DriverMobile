import 'package:equatable/equatable.dart';

/// One photo-proof upload in a stop's `delivery.proofFiles`.
class TripStopProofFileModel extends Equatable {
  final String fileId;

  /// Signed url of the image; its token changes between requests.
  final String? imageUrl;

  const TripStopProofFileModel({required this.fileId, this.imageUrl});

  factory TripStopProofFileModel.fromJson(Map<String, dynamic> json) =>
      TripStopProofFileModel(
        fileId: json['fileId'] as String? ?? '',
        imageUrl: json['imageUrl'] as String?,
      );

  @override
  List<Object?> get props => [fileId, imageUrl];
}
