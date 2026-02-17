import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/cars/data/repos/car_details_repo.dart';
import 'package:fixon/features/client/cars/presentation/manager/car_details_cubit/car_details_cubit.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/car_details_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CarDetailsView extends StatelessWidget {
  const CarDetailsView({super.key, required this.carId});
  final int carId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CarDetailsCubit(carDetailsRepo: getIt<CarDetailsRepo>())
            ..getCarDetails(carId),
      child: Scaffold(
        appBar: CustomAppBar(title: "car_details".tr()),
        body: CarDetailsViewBody(carId: carId),
      ),
    );
  }
}
