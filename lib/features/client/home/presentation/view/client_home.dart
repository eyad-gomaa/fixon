import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/client_home_view_body.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class ClientHome extends StatelessWidget {
  const ClientHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: SafeArea(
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
                          "مرحبًا بك في FixOn",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        4.height,
                        Row(
                          children: [
                            Icon(TablerIcons.map_pin, color: Colors.black54),
                            3.width,
                            Text(
                              "السعودية - جدة",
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
                IconButton(
                  color: ColorManager.primary,
                  padding: EdgeInsets.all(8),
                  style: IconButton.styleFrom(
                    backgroundColor: ColorManager.primary.withValues(
                      alpha: 0.1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {},
                  icon: Icon(TablerIcons.message_chatbot),
                ),
              ],
            ),
          ),
        ),
      ),
      body: ClientHomeViewBody(),
    );
  }
}
