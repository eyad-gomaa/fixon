import 'package:fixon/core/widgets/scaffold_bg.dart';
import 'package:fixon/features/shared/auth/presentation/view/sign_in/widgets/sign_in_view_body.dart';
import 'package:flutter/material.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ScaffoldBg(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: SignInViewBody(),
        ),
      ),
    );
  }
}
