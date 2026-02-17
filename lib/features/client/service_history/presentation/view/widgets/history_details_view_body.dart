import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/custom_error_widget.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/service_history/presentation/manager/service_history_details_cubit/service_history_details_cubit.dart';
import 'package:fixon/features/client/service_history/presentation/manager/service_history_details_cubit/service_history_details_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HistoryDetailsViewBody extends StatelessWidget {
  const HistoryDetailsViewBody({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServiceHistoryDetailsCubit, ServiceHistoryDetailsState>(
      builder: (context, state) {
        if (state.status == CubitState.error) {
          return CustomErrorWidget(
            onRetry: () {
              context.read<ServiceHistoryDetailsCubit>().getServiceDetails(id);
            },
            errorTitle: "error_loading_service_details".tr(),
            errorMessage: state.message ?? "",
          );
        }
        return RefreshIndicator(
          onRefresh: () async {
            context.read<ServiceHistoryDetailsCubit>().getServiceDetails(id);
          },
          child: Skeletonizer(
            enabled: state.status == CubitState.loading,
            child: Column(
              children: [
                CustomImage(
                  image: state.serviceDetails?.image ?? "",
                  height: 216,
                  width: double.infinity,
                ),
                20.height,
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: ColorManager.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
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
                                  text:
                                      (state.serviceDetails?.serviceName ?? "")
                                          .tr(),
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "last_service_date".tr(),
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium,
                                    ),
                                    WidgetSpan(child: 4.width),
                                    TextSpan(
                                      text:
                                          state.serviceDetails?.serviceDate
                                              ?.toString() ??
                                          "",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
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
                                    state.serviceDetails?.mileage?.toString() ??
                                        "0",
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
                        ],
                      ),
                      20.height,
                      PrimaryButton(
                        text: "technical_condition_of_car".tr(),
                        onPressed: () {
                          context.pushNamed(
                            RouterPath.technicalConditionView,
                            arguments: state.serviceDetails?.id,
                          );
                        },
                      ),
                      20.height,
                      SecondaryButton(
                        text: "rate_service".tr(),
                        onPressed: () {},
                      ),
                    ],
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
