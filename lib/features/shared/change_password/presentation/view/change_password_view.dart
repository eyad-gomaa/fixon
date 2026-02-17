import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/shared/change_password/data/settings_repo.dart';
import 'package:fixon/features/shared/change_password/presentation/manager/change_password_cubit.dart';
import 'package:fixon/features/shared/change_password/presentation/view/widgets/change_password_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChangePasswordCubit(getIt<SettingsRepo>()),
      child: Scaffold(
        appBar: CustomAppBar(title: "change_password".tr()),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: ChangePasswordViewBody(),
        ),
      ),
    );
  }
}
