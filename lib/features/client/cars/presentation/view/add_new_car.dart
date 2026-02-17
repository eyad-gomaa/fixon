import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/cars/presentation/manager/cars_cubit/cars_cubit.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/add_new_car_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddNewCarView extends StatelessWidget {
  const AddNewCarView({super.key, required this.carsCubit});
  final CarsCubit carsCubit;
  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: carsCubit,
      child: Scaffold(
        appBar: CustomAppBar(title: "add_new_car".tr()),
        body: AddNewCarViewBody(),
      ),
    );
  }
}
