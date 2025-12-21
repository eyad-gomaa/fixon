import 'package:fixon/core/widgets/scaffold_bg.dart';
import 'package:fixon/features/shared/auth/presentation/view/forget_password/widgets/assign_password_view_body.dart';
import 'package:flutter/material.dart';

class AssignPasswordView extends StatelessWidget {
  const AssignPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldBg(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: AssignPasswordViewBody(),
        ),
      ),
    );
  }
}