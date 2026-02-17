import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/style_manager/text_style_manager.dart';
import 'package:fixon/core/widgets/buttons/custom_text_button.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/card_decoration.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class ContactUsViewBody extends StatelessWidget {
  const ContactUsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "contact_complaint_question".tr(),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          16.height,
          Text(
            "contact_complaint_question".tr(),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          8.height,
          CustomTextField(maxLines: 5, hint: "write_your_issue".tr()),
          16.height,
          Text(
            "attach_file_optional".tr(),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          8.height,
          Row(
            children: [
              CardDecoration(
                child: Icon(
                  TablerIcons.paperclip,
                  color: ColorManager.subText,
                  size: 24,
                ).paddingSymmetric(horizontal: 40, vertical: 20),
              ),
              12.width,
              Expanded(
                child: Text(
                  "contact_upload_hint".tr(),
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: ColorManager.subText),
                ),
              ),
            ],
          ),
          24.height,
          PrimaryButton(text: "send".tr(), onPressed: () {}),
          16.height,
          Center(
            child: CustomTextButton(text: "cancel".tr(), onPressed: () {}),
          ),
        ],
      ),
    );
  }
}
