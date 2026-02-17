import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/cars/data/repos/cars_repo.dart';
import 'package:fixon/features/client/cars/presentation/manager/cars_cubit/cars_cubit.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/my_cars_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyCarsView extends StatelessWidget {
  const MyCarsView({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) => CarsCubit(carsRepo: getIt<CarsRepo>())..getMyCars(),
      child: Scaffold(
        body: MyCarsViewBody(),
        appBar: CustomAppBar(title: "my_cars".tr()),
      ),
    );
  }
}
