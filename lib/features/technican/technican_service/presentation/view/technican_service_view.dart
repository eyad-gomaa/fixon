import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/technican/technican_service/data/repo/tech_service_repo.dart';
import 'package:fixon/features/technican/technican_service/presentation/manager/teck_service_cubit.dart/teck_service_cubit.dart';
import 'package:fixon/features/technican/technican_service/presentation/view/widgets/technican_service_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicanServiceView extends StatelessWidget {
  const TechnicanServiceView({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          TeckServiceCubit(techServiceRepo: getIt<TechServiceRepo>())
            ..getServiceDetails(id),
      child: Scaffold(
        appBar: CustomAppBar(title: "request_details".tr()),
        body: TechnicanServiceViewBody(id: id),
      ),
    );
  }
}
