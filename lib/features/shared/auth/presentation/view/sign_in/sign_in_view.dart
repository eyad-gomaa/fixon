import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/scaffold_bg.dart';
import 'package:fixon/features/shared/auth/data/repos/sign_in_repo.dart';
import 'package:fixon/features/shared/auth/presentation/manager/sign_in_cubit/sign_in_cubit.dart';
import 'package:fixon/features/shared/auth/presentation/view/sign_in/widgets/sign_in_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInCubit(getIt<SignInRepo>()),
      child: const ScaffoldBg(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: SignInViewBody(),
          ),
        ),
      ),
    );
  }
}
