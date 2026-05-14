import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/scaffold_bg.dart';
import 'package:fixon/features/shared/auth/data/repos/sign_up_repo.dart';
import 'package:fixon/features/shared/auth/presentation/manager/sign_up_cubit/sign_up_cubit.dart';
import 'package:fixon/features/shared/auth/presentation/view/sign_up/widgets/sign_up_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(getIt<SignUpRepo>()),
      child: ScaffoldBg(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: SignUpViewBody(),
          ),
        ),
      ),
    );
  }
}
