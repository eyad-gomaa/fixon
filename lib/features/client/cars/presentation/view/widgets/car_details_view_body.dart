import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/app_logger.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/cars/presentation/manager/car_details_cubit/car_details_cubit.dart';
import 'package:fixon/features/client/cars/presentation/manager/car_details_cubit/car_details_state.dart';
import 'package:fixon/features/client/service_history/data/models/history_model.dart';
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
                    Center(
                      child: CustomImage(
                        image: state.car?.image ?? "",
                        height: context.responsiveHeight(216),
                        width: double.infinity,
                      ),
                    ),
                    16.height,
                    Text(
                      state.car?.brand ?? "",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    8.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 20,
                      children: List.generate(4, (index) {
                        final padding = 16;
                        final spacing = 20;
                        final itemWidth =
                            (context.width - (padding * 2) - (spacing * 3)) / 4;
                        final value = [
                          state.car?.engineCapacity ?? "",
                          state.car?.transmission == "automatic"
                              ? "transmission_automatic".tr()
                              : "transmission_manual".tr(),
                          state.car?.mileage?.toString() ?? "",
                          state.car?.manufactureYear?.toString() ?? "",
                        ][index];
                        final List<String> icons = [
                          Assets.icons.icOil.path,
                          Assets.icons.icTransmission.path,
                          Assets.icons.icSpeed.path,
                          Assets.icons.icCarModel.path,
                        ];
                        return _buildCarDataCard(
                          context: context,
                          itemHeight: itemWidth,
                          value: value,
                          icon: icons[index],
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
                    InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => context.pushNamed(
                        RouterPath.technicalConditionView,
                        arguments: carId,
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          border: Border.all(color: ColorManager.primary),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "technical_condition_of_car".tr(),
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: ColorManager.primary),
                          ),
                        ),
                      ),
                    ),
                    20.height,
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

  Column _buildCarDataCard({
    required BuildContext context,
    required double itemHeight,
    required String value,
    required String icon,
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
          child: Center(
            child: CustomImage(image: icon, height: 36, fit: BoxFit.contain),
          ),
        ),
        8.height,
        SizedBox(
          width: itemHeight,
          child: Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class CarServiseHistoryCard extends StatelessWidget {
  const CarServiseHistoryCard({super.key, required this.history});
  final HistoryModel history;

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
              CustomImage(
                image: history.image ?? Assets.images.logoPng.path,
                height: context.responsiveHeight(48),
                width: context.responsiveWidth(48),
                clipType: ClipType.circle,
                fit: BoxFit.cover,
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
              // context.pushNamed(
              //   RouterPath.technicalConditionView,
              //   arguments: history.id,
              // );
              context.pushNamed(
                RouterPath.historyDetailsView,
                arguments: history.id,
              );
            },
          ),
        ],
      ),
    );
  }
}
