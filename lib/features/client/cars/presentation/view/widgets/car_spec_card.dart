import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CarSpecCard extends StatelessWidget {
  const CarSpecCard({
    super.key,
    required this.width,
    required this.value,
    required this.icon,
  });

  final double width;
  final String value;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 71,
          height: 61,
          decoration: BoxDecoration(
            border: Border.all(color: ColorManager.primary),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Skeleton.ignore(child: CustomImage(image: icon)),
          ),
        ),
        8.height,
        SizedBox(
          width: width,
          child: Text(
            value,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
