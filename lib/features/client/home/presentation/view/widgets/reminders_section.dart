import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/widgets/banners.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/core/widgets/painters/dotted_border_painter.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class RemindersSection extends StatelessWidget {
  const RemindersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("reminders".tr(), style: Theme.of(context).textTheme.titleLarge),
        8.height,
        CustomPaint(
          painter: DottedBorderPainter(
            color: ColorManager.primary,
            strokeWidth: 1,
            dashLength: 4,
            dashSpace: 4,
          ),
          child: Container(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CustomImage(image: Assets.icons.icLamb.path, height: 24),
                16.width,
                Text(
                  "please_update_your_kilometer_counter".tr(),
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: ColorManager.primary),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
