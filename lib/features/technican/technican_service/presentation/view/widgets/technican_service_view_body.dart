import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/car_card.dart';
import 'package:fixon/features/client/home/data/models/car_model.dart';
import 'package:fixon/features/technican/technican_service/presentation/manager/teck_service_cubit.dart/teck_service_cubit.dart';
import 'package:fixon/features/technican/technican_service/presentation/manager/teck_service_cubit.dart/teck_service_state.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TechnicanServiceViewBody extends StatelessWidget {
  const TechnicanServiceViewBody({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TeckServiceCubit, TeckServiceState>(
      listener: (context, state) {
        if (state.updateServiceStatusStatus == CubitState.success) {
          context.read<TeckServiceCubit>().getServiceDetails(id);
        }
      },
      builder: (context, state) {
        return Skeletonizer(
          enabled: state.getTechServiceStatus == CubitState.loading,
          child: RefreshIndicator(
            onRefresh: () async {
              context.read<TeckServiceCubit>().getServiceDetails(id);
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  12.height,
                  // client info
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorManager.border),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          state.techService?.userName ?? "",
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w400),
                        ),
                        4.height,
                        Text(
                          state.techService?.userPhone ?? "",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                  20.height,
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorManager.border),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDataRow(
                          context,
                          title: "address".tr(),
                          icon: Assets.icons.icMapPin.path,
                          description: state.techService?.address ?? "",
                        ),
                        20.height,
                        _buildDataRow(
                          context,
                          title: "requested_service".tr(),
                          icon: Assets.icons.icRequestedService.path,
                          description: state.techService?.serviceName ?? "",
                        ),
                      ],
                    ),
                  ),
                  20.height,
                  Text(
                    "vehicle".tr(),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  10.height,
                  ViewCarCard(car: state.techService?.car ?? CarModel.dummy()),
                  if (state.techService?.mechanicProgress != "completed") ...[
                    20.height,
                    PrimaryButton(
                      isLoading:
                          state.updateServiceStatusStatus == CubitState.loading,
                      onPressed: () async {
                        String status =
                            state.techService?.mechanicProgress ?? "";
                        if (status == 'arrived') {
                          var result = await context.pushNamed(
                            RouterPath.addServiceConditionView,
                            arguments: id,
                          );
                          if (result == true) {
                            if (!context.mounted) return;
                            context.read<TeckServiceCubit>().getServiceDetails(
                              id,
                            );
                          }
                        } else {
                          String nextStatus = getNextStatus(status);
                          context.read<TeckServiceCubit>().updateServiceStatus(
                            id,
                            nextStatus,
                          );
                        }
                      },
                      text: getServiceButtonStatus(
                        state.techService?.mechanicProgress ?? "",
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    ).paddingHorizontal(16);
  }

  Widget _buildDataRow(
    BuildContext context, {
    required String title,
    required String icon,
    required String description,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: ColorManager.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomImage(
            image: icon,
            height: 17,
            color: ColorManager.primary,
          ),
        ),
        10.width,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("$title:"),
            4.height,
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: ColorManager.secondaryText,
              ),
            ),
          ],
        ),
      ],
    );
  }

  getServiceButtonStatus(String status) {
    switch (status) {
      case 'pending':
        return 'on_the_way'.tr();
      case 'on_the_way':
        return 'arrived'.tr();
      case 'arrived':
        return 'finish_service'.tr();
      case 'completed':
        return 'finish_service'.tr();
      default:
        return ''.tr();
    }
  }

  getNextStatus(String status) {
    switch (status) {
      case 'pending':
        return 'on_the_way';
      case 'on_the_way':
        return 'arrived';
      case 'arrived':
        return 'completed';
    }
  }
}
