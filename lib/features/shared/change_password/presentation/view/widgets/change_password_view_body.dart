import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:flutter/material.dart';

class ChangePasswordViewBody extends StatelessWidget {
  const ChangePasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        10.height,
        CustomTextField(
          hint: "current_password".tr(),
          label: "current_password".tr(),
          isPassword: true,
        ),
        CustomTextField(
          hint: "new_password".tr(),
          label: "new_password".tr(),
          isPassword: true,
        ),
        CustomTextField(
          hint: "confirm_new_password".tr(),
          label: "confirm_new_password".tr(),
          isPassword: true,
        ),
        5.height,
        PrimaryButton(text: "save_changes".tr(), onPressed: () {}),
      ],
    );
  }
}
