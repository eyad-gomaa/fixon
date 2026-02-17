import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/technican/technican_service/data/repo/tech_service_repo.dart';
import 'package:fixon/features/technican/technican_service/presentation/manager/cubit/add_service_condition_cubit.dart';
import 'package:fixon/features/technican/technican_service/presentation/view/widgets/add_service_condition_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddServiceConditionView extends StatelessWidget {
  const AddServiceConditionView({super.key, required this.serviceId});
  final int serviceId;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddServiceConditionCubit(getIt<TechServiceRepo>())..getCarConditionStructure(),
      child: Scaffold(
        appBar: CustomAppBar(title: "service_condition".tr()),
        body: AddServiceConditionViewBody(serviceId: serviceId),
      ),
    );
  }
}
