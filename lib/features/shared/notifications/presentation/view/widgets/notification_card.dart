import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/card_decoration.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CardDecoration(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomImage(image: Assets.icons.notification.path),
              10.width,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "عنوان الإشعار",
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  8.height,
                  Text(
                    "وصف الإشعار",
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: ColorManager.subText,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Text(
            "20 مارس",
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: ColorManager.subText),
          ),
        ],
      ),
    );
  }
}
