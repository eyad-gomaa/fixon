import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart'
    show ThemeManager;
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/service_history/data/models/history_model.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CarServiseHistoryCard extends StatelessWidget {
  const CarServiseHistoryCard({
    super.key,
    required this.history,
    this.isPastBooking = false,
  });

  final HistoryModel history;
  final bool isPastBooking;

  @override
  Widget build(BuildContext context) {
    return Container(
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
              // صورة الخدمة مستثناة من الشيمر
              Skeleton.ignore(
                child: CustomImage(
                  image: history.image ?? Assets.images.logoPng.path,
                  height: context.responsiveHeight(48),
                  width: context.responsiveWidth(48),
                  clipType: ClipType.circle,
                  fit: BoxFit.cover,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "service_name_label".tr(),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        WidgetSpan(child: 4.width),
                        TextSpan(
                          text: (history.name ?? "").tr(),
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
                          text: "service_date_label".tr(),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        WidgetSpan(child: 4.width),
                        TextSpan(
                          text: (history.date ?? "").tr(),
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
          PrimaryButton(
            text: "more_details".tr(),
            onPressed: () {
              context.pushNamed(
                RouterPath.bookingConfirmedView,
                arguments: {'id': history.id, 'isPastBooking': isPastBooking},
              );
            },
          ),
        ],
      ),
    );
  }
}
