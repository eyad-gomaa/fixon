import 'package:fixon/core/widgets/scaffold_bg.dart';
import 'package:fixon/features/shared/auth/presentation/view/widgets/user_type_view_body.dart';
import 'package:flutter/material.dart';

class UserTypeView extends StatelessWidget {
  const UserTypeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldBg(body: UserTypeViewBody());
  }
}
