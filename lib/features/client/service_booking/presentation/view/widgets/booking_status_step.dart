import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/icon_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:flutter/material.dart';

class BookingStatusStep extends StatelessWidget {
  const BookingStatusStep({
    super.key,
    required this.title,
    required this.date,
    required this.time,
    required this.isCompleted,
    required this.isLast,
    this.showTechnicianIcon = false,
  });

  final String title;
  final String? date;
  final String? time;
  final bool isCompleted;
  final bool isLast;
  final bool showTechnicianIcon;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted
                      ? ColorManager.primary
                      : ColorManager.border,
                  border: Border.all(
                    color: isCompleted
                        ? ColorManager.primary
                        : ColorManager.subText.withAlpha(100),
                    width: 2,
                  ),
                ),
                child: isCompleted
                    ? const Icon(Icons.check, size: 10, color: Colors.white)
                    : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: isCompleted
                        ? ColorManager.primary
                        : ColorManager.border,
                  ),
                ),
            ],
          ),
          12.width,
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isCompleted
                          ? ColorManager.secondaryText
                          : ColorManager.subText,
                    ),
                  ),
                  4.height,
                  if (date != null || time != null)
                    Row(
                      children: [
                        if (time != null)
                          Text(
                            "${"time_label".tr()} : $time",
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: ColorManager.subText),
                          ),
                        if (time != null && date != null) 16.width,
                        if (date != null)
                          Text(
                            "${"date_label".tr()} : $date",
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: ColorManager.subText),
                          ),
                      ],
                    ),
                  if (showTechnicianIcon) ...[
                    8.height,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: CustomImage(
                        image: IconManager.carrepair,
                        height: 32,
                        width: 32,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
