import 'dart:developer';

import 'package:easy_localization/easy_localization.dart'
    show StringTranslateExtension, DateFormat;
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_details_cubit/service_details_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_details_cubit/service_details_state.dart';
import 'package:fixon/features/client/service_booking/presentation/view/select_location_view.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:locuaz_wheel_pickers/locuaz_wheel_pickers.dart';

class SelectServiceDetailsViewBody extends StatelessWidget {
  const SelectServiceDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServiceDetailsCubit, ServiceDetailsState>(
      builder: (context, state) {
        return Container(
          margin: const EdgeInsets.all(16),
          width: double.infinity,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: ColorManager.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(10),
                blurRadius: 16,
                offset: Offset(0, 0),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                8.height,
                // ===== التاريخ =====
                Row(
                  children: [
                    CustomImage(image: Assets.icons.icCalendar.path),
                    4.width,
                    Text(
                      "date".tr(),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                8.height,
                Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: Theme.of(
                      context,
                    ).colorScheme.copyWith(primary: ColorManager.primary),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: ColorManager.border),
                    ),
                    child: CalendarDatePicker(
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                      onDateChanged: (date) {
                        final dateString = DateFormat(
                          'yyyy-MM-dd',
                        ).format(date);
                        context.read<ServiceDetailsCubit>().selectDate(
                          dateString,
                        );
                      },
                    ),
                  ),
                ),
                16.height,
                // ===== الوقت =====
                Row(
                  children: [
                    CustomImage(image: Assets.icons.icCalendar.path),
                    4.width,
                    Text(
                      "time".tr(),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                8.height,
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: ColorManager.border),
                  ),
                  child: Center(
                    child: SizedBox(
                      height: 130,
                      width: context.width * 0.7,
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: WTimePicker(
                          use24Hour: false,
                          showSeconds: false,
                          showSeparator: true,
                          textStyle: (is24Hour) => Theme.of(context)
                              .textTheme
                              .titleMedium!
                              .copyWith(color: ColorManager.primary),
                          onChanged: (time) {
                            // Send time as is, formatting will be handled in the model
                            final minute = time.minute.toString().padLeft(
                              2,
                              '0',
                            );
                            context.read<ServiceDetailsCubit>().selectTime(
                              '${time.hour}:$minute',
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
                16.height,
                // ===== الموقع =====
                Row(
                  children: [
                    CustomImage(image: Assets.icons.icMapPin.path),
                    4.width,
                    Text(
                      "location".tr(),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                8.height,
                GestureDetector(
                  onTap: () async {
                    // فتح صفحة اختيار الموقع
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SelectLocationView(),
                      ),
                    );

                    // إذا تم اختيار موقع
                    if (result != null && result is Map<String, dynamic>) {
                      if (context.mounted) {
                        log(result.toString());
                        context.read<ServiceDetailsCubit>().selectLocation(
                          lat: result['lat'],
                          lng: result['lng'],
                          locationName: result['locationName'],
                        );
                      }
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: state.locationName != null
                            ? ColorManager.primary
                            : ColorManager.border,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(
                          Icons.chevron_left,
                          color: ColorManager.subText,
                          size: 20,
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Flexible(
                                child: Text(
                                  state.locationName ?? "saudi_jeddah".tr(),
                                  textAlign: TextAlign.end,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: state.locationName != null
                                            ? ColorManager.secondaryText
                                            : ColorManager.subText,
                                      ),
                                ),
                              ),
                              8.width,
                              Icon(
                                Icons.location_on_outlined,
                                color: state.locationName != null
                                    ? ColorManager.primary
                                    : ColorManager.subText,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
