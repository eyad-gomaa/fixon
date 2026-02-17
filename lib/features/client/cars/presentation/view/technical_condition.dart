import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/cars/data/repos/technican_condition_repo.dart';
import 'package:fixon/features/client/cars/presentation/manager/technican_condition_cubit/technican_condition_cubit.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/technical_condition_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicalConditionView extends StatelessWidget {
  const TechnicalConditionView({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TechnicanConditionCubit(
        technicanConditionRepo: getIt<TechnicanConditionRepo>(),
      )..getTechnicanCondition(id),
      child: Scaffold(
        appBar: CustomAppBar(title: "technical_condition".tr()),
        body: TechnicalConditionViewBody(id: id),
      ),
    );
  }
}
