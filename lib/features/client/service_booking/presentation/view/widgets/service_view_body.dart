import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/fields/custom_drop_down.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/available_services_section.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_cubit/service_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_cubit/service_state.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/service_review_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ServiceViewBody extends StatelessWidget {
  const ServiceViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServiceCubit, ServiceState>(
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            context.read<ServiceCubit>().getServiceDetails(
              state.service?.id ?? 0,
            );
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Skeletonizer(
              enabled: state.getServiceDetailsStatus == CubitState.loading,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "details".tr(),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  8.height,
                  Text(
                    state.service?.description ?? "",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  16.height,
                  CustomDropDown(
                    hint: "select_variant".tr(),
                    value: () {
                      final variants = state.service?.variants ?? [];
                      final selectedId = state.selectedVariantId;
                      for (final v in variants) {
                        if (v.id == selectedId) {
                          return v.name?.toString() ?? "";
                        }
                      }
                      return "";
                    }(),
                    items:
                        state.service?.variants
                            .map(
                              (e) => CustomDropDownItem(
                                title: e.name ?? "",
                                value: e.id.toString(),
                              ),
                            )
                            .toList() ??
                        [],
                    onChanged: (item) {
                      context.read<ServiceCubit>().selectVariant(
                        int.parse(item.value ?? "0"),
                      );
                    },
                  ),
                  16.height,
                  Text(
                    "price".tr(),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  8.height,
                  Text(
                    "${state.service?.price} ${"sr".tr()}",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  16.height,

                  Text(
                    "service_reviews".tr(),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  8.height,
                  ServiceReviewsData(service: state.service),
                  16.height,

                  if (state.service?.similarServices.isNotEmpty ?? false)
                    Text(
                      "similar_services".tr(),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  if (state.service?.similarServices.isNotEmpty ?? false)
                    Row(
                      spacing: 16,
                      children: List.generate(
                        state.service?.similarServices.length != null &&
                                (state.service?.similarServices.length ?? 0) < 3
                            ? (state.service?.similarServices.length ?? 0)
                            : 3,
                        (index) => AvailableServiceCard(
                          image:
                              state.service?.similarServices[index].icon ?? '',
                          title:
                              state.service?.similarServices[index].name ?? '',
                          onTap: () {
                            context.pushReplacementNamed(
                              RouterPath.serviceView,
                              arguments: state.service?.similarServices[index],
                            );
                          },
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
