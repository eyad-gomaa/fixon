import 'package:fixon/core/widgets/scaffold_bg.dart';
import 'package:fixon/features/shared/auth/presentation/view/forget_password/widgets/forget_password_otp_view_body.dart';
import 'package:flutter/material.dart';

class ForgetPasswordOtpView extends StatelessWidget {
  const ForgetPasswordOtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ScaffoldBg(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: ForgetPasswordOtpViewBody(),
        ),
      ),
    );
  }
}
