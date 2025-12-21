import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class CarDetailsViewBody extends StatelessWidget {
  const CarDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImage(
              image: Assets.images.onBoardingBg.path,
              height: context.responsiveHeight(216),
              width: double.infinity,
            ),
            16.height,
            Text(
              "تويوتا كورولا",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            8.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: List.generate(4, (index) {
                final padding = 16;
                final spacing = 20;
                final itemWidth =
                    (context.width - (padding * 2) - (spacing * 3)) / 4;
                return _buildCarDataCard(
                  context: context,
                  itemHeight: itemWidth,
                );
              }),
            ),
            20.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "تاريخ أخر صيانة :",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      TextSpan(
                        text: "22 مارس 2025",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: ThemeManager.getSubTextTheme(context).color,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "عند 24.000 كم",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: ThemeManager.getSubTextTheme(context).color,
                  ),
                ),
              ],
            ),
            16.height,
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => context.pushNamed(RouterPath.technicalConditionView),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  border: Border.all(color: ColorManager.primary),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    "الحالة الفنية للسيارة",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: ColorManager.primary,
                    ),
                  ),
                ),
              ),
            ),
            20.height,
            Text(
              "سجل صيانة سابقة :",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            8.height,
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: ColorManager.primary),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomImage(
                        image: Assets.images.logoPng.path,
                        height: context.responsiveHeight(48),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "اسم الخدمه :",
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                TextSpan(
                                  text: " تغيير البطارية",
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: ThemeManager.getSubTextTheme(
                                          context,
                                        ).color,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          10.height,
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "تاريخ الخدمة :",
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                TextSpan(
                                  text: " 22 مارس 2025",
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: ThemeManager.getSubTextTheme(
                                          context,
                                        ).color,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ).paddingHorizontal(16),
                  16.height,
                  PrimaryButton(text: "المزيد من التفاصيل", onPressed: () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Column _buildCarDataCard({
    required BuildContext context,
    required double itemHeight,
  }) {
    return Column(
      children: [
        Container(
          width: itemHeight,
          height: itemHeight,
          decoration: BoxDecoration(
            border: Border.all(color: ColorManager.primary),
            borderRadius: BorderRadius.circular(12),
          ),
          child: CustomImage(
            image: Assets.icons.icChangeOil.path,
            height: 38,
            fit: BoxFit.scaleDown,
          ),
        ),
        8.height,
        Text(
          "1.6 لتر",
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
