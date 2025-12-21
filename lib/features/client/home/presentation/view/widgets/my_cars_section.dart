import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/widgets/banners.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/core/widgets/painters/dotted_border_painter.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/car_card.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class MyCarsSection extends StatelessWidget {
  const MyCarsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("my_cars".tr(), style: Theme.of(context).textTheme.titleLarge),
            Text(
              "show_more".tr(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: ThemeManager.getSubTextTheme(context).color,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        16.height,
        Row(children: [CarCard(), 16.width, CarCard()]),
      ],
    );
  }
}
