import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class ScaffoldBg extends StatelessWidget {
  const ScaffoldBg({super.key, this.image, required this.body});
  final String? image;
  final Widget body;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          CustomImage(
            image: image ?? Assets.images.scaffoldBg.path,
            fit: BoxFit.cover,
          ),
          body,
        ],
      ),
    );
  }
}
