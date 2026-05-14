import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/assets_manager/icon_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/cars/presentation/manager/car_details_cubit/car_details_cubit.dart';
import 'package:fixon/features/client/cars/presentation/manager/car_details_cubit/car_details_state.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/car_service_history_card.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/car_spec_card.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/update_mileage_dialog.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CarDetailsViewBody extends StatelessWidget {
  const CarDetailsViewBody({super.key, required this.carId});
  final int carId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CarDetailsCubit, CarDetailsState>(
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            context.read<CarDetailsCubit>().getCarDetails(carId);
          },
          child: Skeletonizer(
            enabled: state.status == CubitState.loading,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // صورة السيارة - مستثناة من الشيمر
                    Skeleton.ignore(
                      child: Center(
                        child: CustomImage(
                          image: state.car?.image ?? "",
                          height: context.responsiveHeight(216),
                          width: double.infinity,
                        ),
                      ),
                    ),
                    16.height,
                    Text(
                      state.car?.brand ?? "",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    8.height,
                    // كروت المواصفات - الأيقونات مستثناة من الشيمر
                    CarSpecsGrid(state: state),
                    20.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "last_service_date".tr(),
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              WidgetSpan(child: 4.width),
                              TextSpan(
                                text:
                                    state.car?.lastServiceDate?.toString() ??
                                    "",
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
                        Text(
                          "at_km".tr(
                            args: [
                              state.car?.lastServiceMileage?.toString() ?? "0",
                            ],
                          ),
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: ThemeManager.getSubTextTheme(
                                  context,
                                ).color,
                              ),
                        ),
                      ],
                    ),
                    16.height,
                    if (state.car?.needsMileageUpdate == true) ...[
                      PrimaryButton(
                        text: 'update_kilometer_counter'.tr(),
                        onPressed: () {
                          UpdateMileageDialog.show(
                            context: context,
                            carId: carId,
                          );
                        },
                      ),
                      16.height,
                    ],
                    if (state.car?.previousServiceHistory.isNotEmpty ??
                        false) ...[
                      Text(
                        "previous_service_history".tr(),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      8.height,
                      ...state.car?.previousServiceHistory
                              .map(
                                (history) => CarServiseHistoryCard(
                                  history: history,
                                  isPastBooking: true,
                                ).paddingOnly(bottom: 16),
                              )
                              .toList() ??
                          [],
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class CarSpecsGrid extends StatelessWidget {
  const CarSpecsGrid({super.key, required this.state});

  final CarDetailsState state;

  @override
  Widget build(BuildContext context) {
    const spacing = 20;

    final values = [
      state.car?.engineCapacity ?? "",
      state.car?.transmission == "automatic"
          ? "transmission_automatic".tr()
          : "transmission_manual".tr(),
      state.car?.mileage?.toString() ?? "",
      state.car?.manufactureYear?.toString() ?? "",
    ];

    final icons = [
      Assets.icons.icOil.path,
      IconManager.icTransmission,
      Assets.icons.icSpeed.path,
      IconManager.carModel,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: spacing.toDouble(),
      children: List.generate(
        4,
        (index) =>
            CarSpecCard(width: 32, value: values[index], icon: icons[index]),
      ),
    );
  }
}
