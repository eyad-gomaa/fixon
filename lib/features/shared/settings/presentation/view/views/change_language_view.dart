import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/shared/settings/presentation/view/widgets/change_language_view_body.dart';
import 'package:flutter/material.dart';

class ChangeLanguageView extends StatelessWidget {
  const ChangeLanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "change_language".tr()),
      body: ChangeLanguageViewBody(),
    );
  }
}