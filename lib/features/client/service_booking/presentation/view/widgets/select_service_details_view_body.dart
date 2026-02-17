import 'package:awesome_calendart/awesome_calendart.dart';
import 'package:easy_localization/easy_localization.dart'
    show StringTranslateExtension, DateFormat;
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_details_cubit/service_details_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_details_cubit/service_details_state.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/time_picker_wheel.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:locuaz_wheel_pickers/locuaz_wheel_pickers.dart';
import 'package:skeletonizer/skeletonizer.dart';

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
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: ColorManager.border),
                  ),
                  child: AwesomeCalenDart(
                    onDateSelected: (date) {
                      print(date);
                      final dateString = DateFormat('yyyy-MM-dd').format(date);
                      context.read<ServiceDetailsCubit>().selectDate(
                        dateString,
                      );
                    },
                    elevation: 0,
                    borderRadius: 16,
                    locale: LocaleType.en,
                    displayFullMonthName: false,
                    theme: AwesomeTheme(
                      selectedDateBackgroundColor: ColorManager.primary,
                    ),
                  ),
                ),
                16.height,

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
                      width: context.width * 0.5,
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
                            print(
                              'Selected time: ${time.hour}:${time.minute}:${time.isAm ? 'AM' : 'PM'}',
                            );
                            context.read<ServiceDetailsCubit>().selectTime(
                              '${time.hour}:${time.minute}:${time.isAm ? 'AM' : 'PM'}',
                            );
                          },
                        ),
                      ),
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
