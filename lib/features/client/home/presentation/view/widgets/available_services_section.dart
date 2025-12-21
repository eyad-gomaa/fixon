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

class AvailableServicesSection extends StatelessWidget {
  const AvailableServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "available_services".tr(),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        8.height,
        GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          children: [
            _buildServiceCard(
              context: context,
              image: Assets.icons.icCarCare.path,
              title: "car_care".tr(),
              onTap: () {},
            ),
            _buildServiceCard(
              context: context,
              image: Assets.icons.icBatteryChange.path,
              title: "battery_change".tr(),
              onTap: () {},
            ),
            _buildServiceCard(
              context: context,
              image: Assets.icons.icTiersCheck.path,
              title: "tire_check".tr(),
              onTap: () {},
            ),
            _buildServiceCard(
              context: context,
              image: Assets.icons.icTechnicalCheck.path,
              title: "technical_check".tr(),
              onTap: () {},
            ),
            _buildServiceCard(
              context: context,
              image: Assets.icons.icChangeOil.path,
              title: "oil_change".tr(),
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceCard({
    required BuildContext context,
    required String image,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: ColorManager.subText.withAlpha(50)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImage(image: image, height: 40),
            16.height,
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: ThemeManager.getSecondaryTextColor(context),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
