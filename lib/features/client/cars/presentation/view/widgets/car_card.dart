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

class CarCard extends StatelessWidget {
  const CarCard({super.key, required this.car});
  final CarModel car;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ColorManager.subText.withAlpha(50), width: 1),
        color: ColorManager.white,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 2,
                child: CustomImage(
                  image: car.image ?? Assets.images.logoPng.path,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              if (car.needsMileageUpdate == true)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: ColorManager.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        '!',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),

          // البيانات
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // اسم السيارة
                Text(
                  car.brand ?? "",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: ThemeManager.getSecondaryTextColor(context),
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                4.height,
                // السنة والكيلومترات
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        car.manufactureYear?.toString() ?? "",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: ThemeManager.getSubTextTheme(context).color,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    8.width,
                    Flexible(
                      child: Text(
                        "${car.mileage?.toString() ?? ""} ${"km".tr()}",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: ThemeManager.getSubTextTheme(context).color,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Expanded(child: SizedBox()),

          GestureDetector(
            onTap: () {
              context.pushNamed(RouterPath.carDetailsView, arguments: car.id);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(color: ColorManager.primary),
              child: Center(
                child: Text(
                  'more_details'.tr(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: ColorManager.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ViewCarCard extends StatelessWidget {
  const ViewCarCard({super.key, required this.car});
  final CarModel car;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(4),
              topRight: Radius.circular(4),
            ),
            border: Border.all(color: ColorManager.border),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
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
      ],
    );
  }
}
