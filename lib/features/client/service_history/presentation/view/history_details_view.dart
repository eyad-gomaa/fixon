import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/service_history/data/repo/service_details_repo.dart';
import 'package:fixon/features/client/service_history/presentation/manager/service_history_details_cubit/service_history_details_cubit.dart';
import 'package:fixon/features/client/service_history/presentation/view/widgets/history_details_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HistoryDetailsView extends StatelessWidget {
  const HistoryDetailsView({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ServiceHistoryDetailsCubit(
        serviceDetailsRepo: getIt<ServiceDetailsRepo>(),
      )..getServiceDetails(id),
      child: Scaffold(
        appBar: CustomAppBar(title: "service_details".tr()),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: HistoryDetailsViewBody(id: id),
        ),
      ),
    );
  }
}
