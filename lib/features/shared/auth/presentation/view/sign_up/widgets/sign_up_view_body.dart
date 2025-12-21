import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/shared/auth/presentation/view/sign_in/widgets/sign_in_view_body.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class SignUpViewBody extends StatelessWidget {
  const SignUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomImage(
                  image: Assets.images.logoPng.path,
                  height: context.responsiveHeight(44),
                  fit: BoxFit.scaleDown,
                ),
                12.width,
                Text(
                  "create_new_account".tr(),
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            44.height,
            CustomTextField(hint: "full_name".tr(), label: "full_name".tr()),
            12.height,
            CustomTextField(hint: "email".tr(), label: "email".tr()),
            12.height,
            CustomTextField(
              hint: "phone".tr(),
              label: "phone".tr(),
              keyboardType: TextInputType.phone,
            ),
            12.height,
            CustomTextField(
              hint: "password".tr(),
              label: "password".tr(),
              isPassword: true,
            ),
            12.height,
            Row(
              children: [
                Checkbox(
                  value: true,
                  onChanged: (value) {},
                  activeColor: ColorManager.primary,
                  side: BorderSide(color: ColorManager.primary),
                  checkColor: ColorManager.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                Text(
                  "agree_to_terms_and_conditions".tr(),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
            24.height,
            PrimaryButton(text: "sign_up".tr(), onPressed: () {}),
            24.height,
            SocialAuth(),
            40.height,
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "already_have_an_account".tr(),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: ColorManager.subText,
                    ),
                  ),
                  WidgetSpan(child: 4.width),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: Text(
                        "sign_in".tr(),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: ColorManager.primary,
                          decoration: TextDecoration.underline,
                          decorationColor: ColorManager.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
