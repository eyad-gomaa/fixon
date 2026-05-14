import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/shared/change_password/data/settings_repo.dart';
import 'package:fixon/features/shared/change_password/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:fixon/features/shared/settings/presentation/view/widgets/settings_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(settingsRepo: getIt<SettingsRepo>()),
      child: Scaffold(
        appBar: CustomAppBar(title: "settings".tr(), showBackButton: false),
        body: SettingsViewBody(),
      ),
    );
  }
}
