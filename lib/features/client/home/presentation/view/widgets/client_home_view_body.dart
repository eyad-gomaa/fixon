import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/widgets/banners.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/core/widgets/painters/dotted_border_painter.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/available_services_section.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/my_cars_section.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/reminders_section.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class ClientHomeViewBody extends StatelessWidget {
  const ClientHomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Banners(banners: [Assets.images.scaffoldBg.path]),
          16.height,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RemindersSection(),
                16.height,
                AvailableServicesSection(),
                16.height,
                MyCarsSection(),
              ],
            ),
          ),
          150.height,
        ],
      ),
    );
  }
}
