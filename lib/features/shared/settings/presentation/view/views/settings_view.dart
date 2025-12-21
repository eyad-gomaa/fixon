import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/shared/settings/presentation/view/widgets/settings_view_body.dart';
import 'package:flutter/material.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "settings".tr()),
      body: SettingsViewBody(),
    );
  }
}
