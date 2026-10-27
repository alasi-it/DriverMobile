import 'dart:io';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/network/remote/end_points.dart';
import 'package:isnad_worker/core/services/file_loader_service.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:shimmer/shimmer.dart';
import 'package:isnad_worker/core/style/app_colors.dart';

class CachedImageWidget extends StatelessWidget {
  const CachedImageWidget({
    super.key,
    this.imageUrl,
    this.fileId,
    this.directoryId,
    this.localFile,
    this.fit = BoxFit.cover,
    this.height,
    this.width,
    this.radius,
  }) : assert(
         imageUrl != null ||
             fileId != null ||
             localFile != null ||
             directoryId != null,
         'One of imageUrl, fileId, directoryId, or localFile must be provided',
       );

  final String? imageUrl;
  final String? fileId;
  final String? directoryId;
  final File? localFile;
  final BoxFit fit;
  final double? height, width, radius;

  bool get _isNetwork =>
      imageUrl != null &&
      (imageUrl!.startsWith('http://') ||
          imageUrl!.startsWith('https://') ||
          imageUrl!.startsWith('/'));

  bool get _isSvg =>
      imageUrl != null && imageUrl!.toLowerCase().endsWith('.svg');

  bool get _isAsset => imageUrl?.startsWith('assets/') ?? false;

  @override
  Widget build(BuildContext context) {
    Widget image;

    if (directoryId != null && directoryId!.isNotEmpty) {
      return _DirectoryProfileImage(
        directoryId: directoryId!,
        height: height,
        width: width,
        radius: radius,
        fit: fit,
      );
    }

    if (fileId != null && fileId!.isNotEmpty) {
      return _FileIdImage(
        fileId: fileId!,
        fallbackAsset: _isAsset ? imageUrl : null,
        height: height,
        width: width,
        radius: radius,
        fit: fit,
      );
    }

    if ((imageUrl == null || imageUrl!.isEmpty) && localFile == null) {
      return _errorPlaceholder(height, width, radius, fit);
    }

    if (localFile != null) {
      image = Image.file(
        localFile!,
        fit: fit,
        height: height,
        width: width,
        errorBuilder: (_, _, _) => Image.asset(AppImages.errorImage, fit: fit),
      );
    } else if (_isAsset) {
      image = _assetImage(imageUrl!, height, width, fit);
    } else if (_isSvg && _isNetwork) {
      image = SvgPicture.network(
        imageUrl!,
        fit: fit,
        height: height,
        width: width,
        placeholderBuilder: (_) => _shimmer(height, width, radius),
        errorBuilder: (_, _, _) => Image.asset(AppImages.errorImage, fit: fit),
      );
    } else if (_isNetwork) {
      image = CachedNetworkImage(
        imageUrl: imageUrl!.startsWith('/uploads')
            ? (BASEIMAGEURL + imageUrl!)
            : imageUrl!,
        fit: fit,
        height: height,
        width: width,
        placeholder: (context, url) => _shimmer(height, width, radius),
        errorWidget: (context, url, error) =>
            Image.asset(AppImages.errorImage, fit: fit),
      );
    } else {
      // Neither a bundled asset nor a URL: Image.asset would throw.
      return _errorPlaceholder(height, width, radius, fit);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius ?? 0),
      child: image,
    );
  }
}

Widget _shimmer(double? height, double? width, [double? radius]) {
  return Shimmer.fromColors(
    baseColor: AppColors.shimmerBase,
    highlightColor: AppColors.shimmerHighlight,
    child: AppContainer(
      height: height ?? 120,
      width: width ?? double.infinity,
      color: AppColors.shimmerBase,
      borderRadius: BorderRadius.circular(radius ?? 0),
    ),
  );
}

/// Bundled svg or raster asset; a path missing from the bundle shows the error
/// image instead of throwing.
Widget _assetImage(String path, double? height, double? width, BoxFit fit) {
  Widget error(BuildContext _, Object _, StackTrace? _) =>
      Image.asset(AppImages.errorImage, fit: fit, height: height, width: width);

  if (path.toLowerCase().endsWith('.svg')) {
    return SvgPicture.asset(
      path,
      fit: fit,
      height: height,
      width: width,
      errorBuilder: error,
    );
  }
  return Image.asset(
    path,
    fit: fit,
    height: height,
    width: width,
    errorBuilder: error,
  );
}

Widget _errorPlaceholder(
  double? height,
  double? width,
  double? radius,
  BoxFit fit,
) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(radius ?? 0),
    child: Image.asset(
      AppImages.errorImage,
      fit: fit,
      height: height,
      width: width,
    ),
  );
}

class _FileIdImage extends StatefulWidget {
  const _FileIdImage({
    required this.fileId,
    this.fallbackAsset,
    this.height,
    this.width,
    this.radius,
    this.fit = BoxFit.cover,
  });

  final String fileId;

  /// Shown instead of the error image when the file can't be loaded.
  final String? fallbackAsset;
  final double? height, width, radius;
  final BoxFit fit;

  @override
  State<_FileIdImage> createState() => _FileIdImageState();
}

class _FileIdImageState extends State<_FileIdImage> {
  late Future<Uint8List?> _future;

  @override
  void initState() {
    super.initState();
    _future = loadFileBytes(widget.fileId);
  }

  Widget _fallback() {
    final asset = widget.fallbackAsset;
    if (asset == null) {
      return _errorPlaceholder(
        widget.height,
        widget.width,
        widget.radius,
        widget.fit,
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.radius ?? 0),
      child: _assetImage(asset, widget.height, widget.width, widget.fit),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(widget.radius ?? 0),
            child: _shimmer(widget.height, widget.width, widget.radius),
          );
        }
        if (snapshot.hasData) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(widget.radius ?? 0),
            child: Image.memory(
              snapshot.data!,
              height: widget.height,
              width: widget.width,
              fit: widget.fit,
              errorBuilder: (_, _, _) => _fallback(),
            ),
          );
        }
        return _fallback();
      },
    );
  }
}

class _DirectoryProfileImage extends StatefulWidget {
  const _DirectoryProfileImage({
    required this.directoryId,
    this.height,
    this.width,
    this.radius,
    this.fit = BoxFit.cover,
  });

  final String directoryId;
  final double? height, width, radius;
  final BoxFit fit;

  @override
  State<_DirectoryProfileImage> createState() => _DirectoryProfileImageState();
}

class _DirectoryProfileImageState extends State<_DirectoryProfileImage> {
  late Future<Uint8List?> _future;

  @override
  void initState() {
    super.initState();
    _future = _loadImage();
  }

  Future<Uint8List?> _loadImage() async {
    final fileId = await loadDirectoryProfileFileId(widget.directoryId);
    if (fileId == null) return null;
    return loadFileBytes(fileId);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(widget.radius ?? 0),
            child: _shimmer(widget.height, widget.width, widget.radius),
          );
        }
        if (snapshot.hasData) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(widget.radius ?? 0),
            child: Image.memory(
              snapshot.data!,
              height: widget.height,
              width: widget.width,
              fit: widget.fit,
            ),
          );
        }
        return ClipRRect(
          borderRadius: BorderRadius.circular(widget.radius ?? 0),
          child: _assetImage(
            AppImages.defaultImage,
            widget.height,
            widget.width,
            widget.fit,
          ),
        );
      },
    );
  }
}
