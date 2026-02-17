import 'dart:io';

import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/image/custom_network_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomImage extends StatefulWidget {
  const CustomImage({
    super.key,
    required this.image,
    this.fit,
    this.height,
    this.width,
    this.clipType = ClipType.none,
    this.borderRadius,
    this.color,
  });

  final String image;
  final BoxFit? fit;
  final double? height;
  final double? width;
  final ClipType clipType;
  final double? borderRadius;
  final Color? color;
  @override
  State<CustomImage> createState() => _CustomImageState();
}

class _CustomImageState extends State<CustomImage> {
  bool isNetworkImage(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }

  bool isFileImage(String path) {
    return File(path).existsSync();
  }

  @override
  Widget build(BuildContext context) {
    final imageExtension = widget.image.split('.').last.toLowerCase();
    return _applyClipping(getImage(imageExtension));
  }

  Widget getAssetImage(String imageExtension) {
    if (imageExtension == 'svg') {
      return SvgPicture.asset(
        widget.image,
        height: widget.height,
        width: widget.width,
        fit: widget.fit ?? BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildError(),
      );
    } else {
      return Image.asset(
        widget.image,
        height: widget.height,
        width: widget.width,
        fit: widget.fit ?? BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildError(),
      );
    }
  }

  Widget getNetworkImage(String imageExtension) {
    return CustomNetworkImage(
      image: widget.image,
      fit: widget.fit,
      height: widget.height,
      width: widget.width,
      placeholder: _buildPlaceholder(),
      errorWidget: _buildError(),
    );
  }

  Widget getFileImage(String imageExtension) {
    if (imageExtension == 'svg') {
      return SvgPicture.file(
        File(widget.image),
        height: widget.height,
        width: widget.width,
        fit: widget.fit ?? BoxFit.cover,
        colorFilter: ColorFilter.mode(widget.color!, BlendMode.srcIn),
      );
    } else {
      return Image.file(
        File(widget.image),
        height: widget.height,
        width: widget.width,
        fit: widget.fit ?? BoxFit.cover,
      );
    }
  }

  Widget getImage(String imageExtension) {
    if (isNetworkImage(widget.image)) {
      return getNetworkImage(imageExtension);
    } else if (isFileImage(widget.image)) {
      return getFileImage(imageExtension);
    } else {
      return getAssetImage(imageExtension);
    }
  }

  Widget _applyClipping(Widget child) {
    switch (widget.clipType) {
      case ClipType.circle:
        return ClipOval(child: child);
      case ClipType.rect:
        return ClipRRect(
          borderRadius: BorderRadius.circular(
            widget.borderRadius ??
                (widget.height != null && widget.height != double.infinity
                    ? widget.height! / 6
                    : 16),
          ),
          child: child,
        );
      case ClipType.none:
        return child;
    }
  }

  _buildPlaceholder() {
    return;
  }

  _buildError() {
    return Image.asset(
      Assets.images.logoPng.path,
      height: widget.height,
      width: widget.width,
      fit: widget.fit ?? BoxFit.cover,
    );
  }
}

enum ClipType { circle, rect, none }
