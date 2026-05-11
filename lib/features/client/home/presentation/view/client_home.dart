import 'package:fixon/features/client/home/presentation/manager/cubit/home_cubit.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/client_home_app_bar.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/client_home_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClientHome extends StatelessWidget {
  const ClientHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: ClientHomeAppbar(
          userData: context.read<HomeCubit>().state.userData,
        ),
      ),
      body: ClientHomeViewBody(),
    );
  }
}
