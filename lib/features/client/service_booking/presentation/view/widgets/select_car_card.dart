import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/home/data/models/car_model.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class SelectCarCard extends StatelessWidget {
  const SelectCarCard({
    super.key,
    required this.car,
    required this.onTap,
    required this.isSelected,
  });
  final CarModel car;
  final Function(CarModel) onTap;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap(car);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          border: Border.all(
            color: isSelected
                ? ColorManager.primary
                : ColorManager.subText.withAlpha(50),
          ),
          color: isSelected
              ? ColorManager.primary.withAlpha(5)
              : Colors.transparent,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CustomImage(
                  image: car.image ?? Assets.images.logoPng.path,
                  height: 40,
                ),
              ),
              16.height,
              Text(
                car.brand ?? "",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: ThemeManager.getSecondaryTextColor(context),
                  fontWeight: FontWeight.bold,
                ),
              ),
              8.height,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    car.manufactureYear?.toString() ?? "",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: ThemeManager.getSubTextTheme(context).color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "${car.mileage?.toString() ?? ""} ${"kilometers".tr()}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: ThemeManager.getSubTextTheme(context).color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
