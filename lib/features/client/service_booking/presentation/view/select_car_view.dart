import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/cars/data/repos/cars_repo.dart';
import 'package:fixon/features/client/cars/presentation/manager/cars_cubit/cars_cubit.dart';
import 'package:fixon/features/client/cars/presentation/manager/cars_cubit/cars_state.dart';
import 'package:fixon/features/client/service_booking/data/models/service_booking_model.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/select_car_cubit/select_car_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/select_car_cubit/select_car_state.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/select_car_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectCarView extends StatelessWidget {
  const SelectCarView({super.key, required this.serviceBooking});
  final ServiceBookingModel serviceBooking;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          lazy: false,
          create: (context) =>
              CarsCubit(carsRepo: getIt<CarsRepo>())..getMyCars(),
        ),
        BlocProvider(lazy: false, create: (context) => SelectCarCubit()),
      ],
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: CustomAppBar(title: "select_car".tr()),
            body: SelectCarViewBody(),
            bottomNavigationBar: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: BlocBuilder<SelectCarCubit, SelectCarState>(
                  builder: (context, state) {
                    return PrimaryButton(
                      text: "next".tr(),
                      isDisabled:
                          context.read<SelectCarCubit>().state.selectedCarId ==
                          null,
                      onPressed: () {
                        context.pushNamed(
                          RouterPath.selectServiceDetailsView,
                          arguments: serviceBooking.copyWith(
                            carId: context
                                .read<SelectCarCubit>()
                                .state
                                .selectedCarId,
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
