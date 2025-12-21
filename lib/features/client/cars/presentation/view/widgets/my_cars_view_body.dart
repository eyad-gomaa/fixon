import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/painters/dotted_border_painter.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/car_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class MyCarsViewBody extends StatelessWidget {
  const MyCarsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          5.height,
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              context.pushNamed(RouterPath.addNewCarView);
            },
            child: CustomPaint(
              painter: DottedBorderPainter(
                color: ColorManager.primary,
                strokeWidth: 2,
                dashLength: 4,
                dashSpace: 4,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 38,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      TablerIcons.circle_plus,
                      size: 24,
                      color: ColorManager.primary,
                    ),
                    8.width,
                    Text(
                      "إضافة مركبة جديدة",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: ThemeManager.getSecondaryTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          16.height,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "my_cars".tr(),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              8.height,
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.95,
                ),
                itemCount: 4,
                itemBuilder: (context, index) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [CarCard()],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
