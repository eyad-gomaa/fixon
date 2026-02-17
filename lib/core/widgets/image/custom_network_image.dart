import 'package:cached_network_image/cached_network_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';

class CustomNetworkImage extends StatelessWidget {
  const CustomNetworkImage({
    super.key,
    required this.image,
    this.fit,
    this.height,
    this.width,
    this.radius, this.placeholder, this.errorWidget,
  });
  final String image;
  final BoxFit? fit;
  final double? height;
  final double? width;
  final double? radius;
  final Widget? placeholder;
  final Widget? errorWidget;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius ?? 0),
      child: CachedNetworkImage(
        height: height,
        width: width,
        imageUrl: image,
        errorWidget: (context, url, error) => errorWidget??
            Image.asset(Assets.images.logoPng.path),
        placeholder: (context, url) => placeholder?? Image.asset(Assets.images.logoPng.path),
        fit: fit ?? BoxFit.cover,
      ),
    );
  }
}
