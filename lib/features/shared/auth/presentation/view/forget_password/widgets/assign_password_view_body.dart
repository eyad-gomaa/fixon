import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:flutter/material.dart';

class AssignPasswordViewBody extends StatelessWidget {
  const AssignPasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          18.height,
          Text(
            "assign_new_password".tr(),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          40.height,
          CustomTextField(
            hint: "password".tr(),
            label: "new_password".tr(),
            isPassword: true,
          ),
          12.height,
          CustomTextField(
            hint: "password".tr(),
            label: "confirm_new_password".tr(),
            isPassword: true,
          ),
          56.height,
          PrimaryButton(text: "confirm".tr(), onPressed: () {}),
        ],
      ),
    );
  }
}
