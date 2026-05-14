import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/service_booking/data/models/service_booking_model.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_details_cubit/service_details_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_details_cubit/service_details_state.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/select_service_details_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectServiceDetailsView extends StatelessWidget {
  const SelectServiceDetailsView({super.key, required this.serviceBooking});
  final ServiceBookingModel serviceBooking;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ServiceDetailsCubit(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: CustomAppBar(title: "service_details".tr()),
            body: SelectServiceDetailsViewBody(),
            bottomNavigationBar:
                BlocBuilder<ServiceDetailsCubit, ServiceDetailsState>(
                  builder: (context, state) {
                    final isLocationSelected =
                        state.lat != null && state.lng != null;

                    return SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: PrimaryButton(
                          isDisabled: !isLocationSelected,
                          text: "next".tr(),
                          onPressed: isLocationSelected
                              ? () {
                                  log(
                                    context
                                        .read<ServiceDetailsCubit>()
                                        .state
                                        .date
                                        .toString(),
                                  );
                                  log(
                                    context
                                        .read<ServiceDetailsCubit>()
                                        .state
                                        .time
                                        .toString(),
                                  );
                                  log(
                                    context
                                        .read<ServiceDetailsCubit>()
                                        .state
                                        .lat
                                        .toString(),
                                  );
                                  log(
                                    context
                                        .read<ServiceDetailsCubit>()
                                        .state
                                        .lng
                                        .toString(),
                                  );
                                  final serviceBooking = this.serviceBooking
                                      .copyWith(
                                        data: context
                                            .read<ServiceDetailsCubit>()
                                            .state
                                            .date,
                                        time: context
                                            .read<ServiceDetailsCubit>()
                                            .state
                                            .time,
                                        lat: context
                                            .read<ServiceDetailsCubit>()
                                            .state
                                            .lat
                                            .toString(),
                                        long: context
                                            .read<ServiceDetailsCubit>()
                                            .state
                                            .lng
                                            .toString(),
                                      );
                                  context.pushNamed(
                                    RouterPath.previewServicePaymentView,
                                    arguments: serviceBooking,
                                  );
                                }
                              : null,
                        ),
                      ),
                    );
                  },
                ),
          );
        },
      ),
    );
  }
}
