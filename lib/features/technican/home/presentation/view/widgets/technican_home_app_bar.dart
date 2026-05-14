import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/assets_manager/icon_manager.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class TechnicanHomeAppbar extends StatelessWidget {
  const TechnicanHomeAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CustomImage(image: Assets.images.logoPng.path, height: 38),
                8.width,
                Column(
                  children: [
                    Text(
                      "welcome_fixon".tr(),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    4.height,
                    Row(
                      children: [
                        Icon(TablerIcons.map_pin, color: Colors.black54),
                        3.width,
                        Text(
                          "saudi_jeddah".tr(),
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: Colors.black54,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                context.pushNamed(RouterPath.notificationsView);
              },
              child: CustomImage(
                image: IconManager.notification,
                height: 32,
                width: 32,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
