import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/technican/history/data/tech_history_repo.dart';
import 'package:fixon/features/technican/history/presentation/manager/cubit/teck_history_cubit.dart';
import 'package:fixon/features/technican/history/presentation/view/widgets/technican_history_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicanHistoryView extends StatelessWidget {
  const TechnicanHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          TeckHistoryCubit(techHistoryRepo: getIt<TechHistoryRepo>()),
      child: Scaffold(
        appBar: CustomAppBar(title: "services_history".tr()),
        body: TechnicanHistoryViewBody(),
      ),
    );
  }
}
