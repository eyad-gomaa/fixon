import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/home/data/models/service_model.dart';
import 'package:fixon/features/client/service_booking/data/models/service_booking_model.dart';
import 'package:fixon/features/client/service_booking/data/repos/service_repo.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_cubit/service_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/select_car_cubit/select_car_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_cubit/service_state.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/service_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceView extends StatelessWidget {
  const ServiceView({super.key, required this.service});
  final ServiceModel service;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              ServiceCubit(serviceRepo: getIt<ServiceRepo>())
                ..getServiceDetails(service.id),
        ),
        BlocProvider(create: (context) => SelectCarCubit()),
      ],
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: CustomAppBar(title: service.name),
            body: ServiceViewBody(),
            bottomNavigationBar: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: BlocSelector<ServiceCubit, ServiceState, int?>(
                  selector: (state) {
                    return state.selectedVariantId;
                  },
                  builder: (context, selectedVariantId) {
                    return PrimaryButton(
                      isDisabled: selectedVariantId == null,
                      text: "book_service".tr(),
                      onPressed: () {
                        context.pushNamed(
                          RouterPath.selectCarView,
                          arguments: ServiceBookingModel(
                            serviceId: service.id,
                            variantId: selectedVariantId,
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
