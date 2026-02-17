import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/features/client/service_booking/data/models/service_details_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class ServiceReviewsData extends StatelessWidget {
  const ServiceReviewsData({
    super.key,
    this.hideButton = false,
    this.service,
    this.shrinkWrap = false,
  });
  final ServiceBookingDetailsModel? service;
  final bool? hideButton;
  final bool? shrinkWrap;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF8F6F9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                service?.averageRating.toString() ?? '0',
                style: Theme.of(context).textTheme.headlineSmall!,
              ),
              8.height,
              CustomRate(
                hideText: true,
                size: 16,
                textSize: 16,
                averageRating: service?.averageRating?.toDouble() ?? 0.0,
              ),
              4.height,
              Text(
                "${service?.ratingCount ?? 0} ${"review".tr()}",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(),
              ),
            ],
          ),
          Column(
            children: [
              _buildRateProgressRow(context, 0),
              _buildRateProgressRow(context, 1),
              _buildRateProgressRow(context, 2),
              _buildRateProgressRow(context, 3),
              _buildRateProgressRow(context, 4),
            ].reversed.toList(),
          ),
        ],
      ),
    );
  }

  Row _buildRateProgressRow(BuildContext context, int index) {
    // index is 1-5 (star rating), but toList has indices 0-4
    final ratingCount = service?.ratingBreakdown?.values.toList()[index] ?? 0;
    final progressValue =
        service?.ratingCount != null && service!.ratingCount != 0
        ? ratingCount / service!.ratingCount!.toDouble()
        : 0.0;

    return Row(
      children: [
        Text(
          (index + 1).toString(),
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: ColorManager.subText),
        ),
        8.width,
        Icon(TablerIcons.star_filled, color: ColorManager.yellow, size: 16),
        8.width,
        SizedBox(
          height: 7,
          width: context.width * 0.35,
          child: LinearProgressIndicator(
            value: progressValue,
            color: ColorManager.primary,
            backgroundColor: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ],
    );
  }
}

class CustomRate extends StatelessWidget {
  const CustomRate({
    this.averageRating,
    super.key,
    this.hideText = false,
    this.size,
    this.textSize,
  });
  final bool? hideText;
  final double? size;
  final double? textSize;
  final double? averageRating;

  @override
  Widget build(BuildContext context) {
    final rating = averageRating ?? 0.0;
    final fullStars = rating.floor();
    final hasPartialStar = rating - fullStars > 0;
    final partialStarFill = rating - fullStars;

    return Row(
      children: [
        Row(
          children: List.generate(5, (index) {
            if (index < fullStars) {
              // Fully colored star
              return Icon(
                TablerIcons.star_filled,
                color: ColorManager.yellow,
                size: size ?? 12,
              ).paddingHorizontal(2);
            } else if (index == fullStars && hasPartialStar) {
              // Partially colored star

              return Stack(
                children: [
                  // Gray background star
                  Icon(
                    TablerIcons.star_filled,
                    color: ColorManager.subText,
                    size: size ?? 12,
                  ).paddingHorizontal(2),
                  // Colored partial star
                  ClipRect(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      widthFactor: partialStarFill,
                      child: Icon(
                        TablerIcons.star_filled,
                        color: ColorManager.yellow,
                        size: size ?? 12,
                      ).paddingHorizontal(2),
                    ),
                  ),
                ],
              );
            } else {
              // Gray star
              return Icon(
                TablerIcons.star_filled,
                color: ColorManager.subText,
                size: size ?? 12,
              ).paddingHorizontal(2);
            }
          }),
        ),
        if (!hideText!) ...[
          4.width,
          Expanded(
            child: Wrap(
              children: [
                Text(
                  "$averageRating",
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: ColorManager.subText,
                    fontSize: textSize,
                  ),
                ),
                // Text(
                //   "(100 تقييم)",
                //   style: Theme.of(context).textTheme.bodySmall!.copyWith(
                //     color: ColorManager.darkGray,
                //     fontSize: textSize,
                //   ),
                // ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
