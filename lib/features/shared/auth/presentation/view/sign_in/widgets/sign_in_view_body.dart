import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class SignInViewBody extends StatelessWidget {
  const SignInViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImage(
              image: Assets.images.logoPng.path,
              height: context.height * 0.1,
              fit: BoxFit.scaleDown,
            ),
            24.height,
            Text(
              "login_welcome_message".tr(),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            44.height,
            CustomTextField(hint: "email".tr(), label: "email".tr()),
            12.height,
            CustomTextField(
              hint: "password".tr(),
              label: "password".tr(),
              isPassword: true,
            ),
            12.height,
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                child: Text(
                  "forget_password".tr(),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                onPressed: () {
                  context.pushNamed(RouterPath.forgetPasswordView);
                },
              ),
            ),
            20.height,
            PrimaryButton(onPressed: () {
              context.pushNamed(RouterPath.clientBottomNavBar);
            }, text: "sign_in".tr()),
            32.height,
            SocialAuth(),
            40.height,
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "don't_have_an_account".tr(),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: ColorManager.subText,
                    ),
                  ),
                  WidgetSpan(child: 4.width),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: GestureDetector(
                      onTap: () {
                        context.pushNamed(RouterPath.signUpView);
                      },
                      child: Text(
                        "sign_up".tr(),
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

class SocialAuth extends StatelessWidget {
  const SocialAuth({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Divider(
                indent: 20,
                endIndent: 20,
                color: ColorManager.subText,
              ),
            ),
            Text(
              "or".tr(),
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(color: ColorManager.subText),
            ),
            Expanded(
              child: Divider(
                indent: 20,
                endIndent: 20,
                color: ColorManager.subText,
              ),
            ),
          ],
        ),
        24.height,
        Row(children: [GoogleSignUp(), 12.width, AppleSignUp()]),
      ],
    );
  }
}

class GoogleSignUp extends StatelessWidget {
  const GoogleSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(vertical: 12),
        child: CustomImage(
          image: Assets.images.google.path,
          height: 24,
          width: 24,
          fit: BoxFit.scaleDown,
        ),
      ),
    );
  }
}

class AppleSignUp extends StatelessWidget {
  const AppleSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(vertical: 12),
        child: CustomImage(
          image: Assets.images.apple.path,
          height: 24,
          width: 24,
          fit: BoxFit.scaleDown,
        ),
      ),
    );
  }
}
