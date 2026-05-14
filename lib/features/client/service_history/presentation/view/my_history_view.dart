import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/service_history/data/repo/history_repo.dart';
import 'package:fixon/features/client/service_history/presentation/manager/service_history_cubit/history_cubit.dart';
import 'package:fixon/features/client/service_history/presentation/view/widgets/my_history_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHistoryView extends StatelessWidget {
  const MyHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HistoryCubit(historyRepo: getIt<HistoryRepo>()),
      child: Scaffold(
        appBar: CustomAppBar(title: "my_history".tr(), showBackButton: false),

        body: MyHistoryViewBody(),
      ),
    );
  }
}
