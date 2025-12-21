import 'package:fixon/core/widgets/scaffold_bg.dart';
import 'package:fixon/features/shared/auth/presentation/view/sign_up/widgets/sign_up_view_body.dart';
import 'package:flutter/material.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldBg(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: SignUpViewBody(),
        ),
      ),
    );
  }
}
