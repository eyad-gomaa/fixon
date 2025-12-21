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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "هل لديك شكوى أو استفسار؟ يسعدنا سماعك ومساعدتك",
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        16.height,
        Text(
          "هل لديك شكوى أو استفسار؟ يسعدنا سماعك ومساعدتك",
          style: Theme.of(context).textTheme.bodySmall,
        ),
        8.height,
        CustomTextField(maxLines: 5, hint: "اكتب مشكلتك أو استفسارك هنا."),
        16.height,
        Text(
          "إرفاق ملف ( اختياري)",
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
                "يمكنك رفع صورة أو ملف داعم لشكواك أو استفسارك، مع التأكد من أن التفاصيل واضحة وقابلة للقراءة",
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: ColorManager.subText),
              ),
            ),
          ],
        ),
        24.height,
        PrimaryButton(text: "إرسال", onPressed: () {}),
        16.height,
        Center(
          child: CustomTextButton(text: "إلغاء", onPressed: () {}),
        ),
      ],
    );
  }
}
