import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/client_home_app_bar.dart';
import 'package:fixon/features/technican/home/data/repos/tech_home_repo.dart';
import 'package:fixon/features/technican/home/presentation/manager/cubit/teck_home_cubit.dart';
import 'package:fixon/features/technican/home/presentation/view/widgets/technican_home_app_bar.dart';
import 'package:fixon/features/technican/home/presentation/view/widgets/technican_home_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicanHomeView extends StatelessWidget {
  const TechnicanHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TeckHomeCubit(techHomeRepo: getIt<TechHomeRepo>())..getCurrentRequests(),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: TechnicanHomeAppbar(),
        ),
        body: TechnicanHomeViewBody(),
      ),
    );
  }
}
