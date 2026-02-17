import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fixon/core/manager/color_manager/color_gradient_manager.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';

class CustomEmptyListWidget extends StatelessWidget {
  const CustomEmptyListWidget({
    super.key,
    this.emptyStateTitle,
    this.emptyStateMessage,
    this.emptyStateImage,
    this.height,
  });

  final String? emptyStateTitle;
  final String? emptyStateMessage;
  final String? emptyStateImage;
  final double? height;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? MediaQuery.of(context).size.height * 0.6,
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImage(
              image: emptyStateImage ?? Assets.images.logoPng.path,
              height: 120,
            ),
            const SizedBox(height: 16),
            ShaderMask(
              shaderCallback: (Rect bounds) {
                return ColorGradientManager.orangeGradient.createShader(bounds);
              },
              child: Text(
                emptyStateTitle ?? 'noData'.tr(),
                style: Theme.of(
                  context,
                ).textTheme.titleLarge!.copyWith(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              emptyStateMessage ?? 'noDataMessage'.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
