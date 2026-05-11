import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/select_location_cubit/select_location_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/select_location_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectLocationView extends StatelessWidget {
  const SelectLocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SelectLocationCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('select_location'.tr()),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        body: const SelectLocationViewBody(),
      ),
    );
  }
}
