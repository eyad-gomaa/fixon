import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/scaffold_bg.dart';
import 'package:fixon/features/shared/auth/data/models/otp_view_arguments.dart';
import 'package:fixon/features/shared/auth/data/repos/otp_repo.dart';
import 'package:fixon/features/shared/auth/presentation/manager/otp_cubit/otp_cubit.dart';
import 'package:fixon/features/shared/auth/presentation/view/otp/widgets/otp_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key, required this.arguments});
  final OtpViewArguments arguments;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OtpCubit(getIt<OtpRepo>()),
      child:  ScaffoldBg(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: OtpViewBody(
              arguments: arguments,
            ),
          ),
        ),
      ),
    );
  }
}
