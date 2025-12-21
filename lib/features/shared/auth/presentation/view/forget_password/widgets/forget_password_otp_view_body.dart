import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/features/shared/auth/presentation/view/forget_password/widgets/timer_widget.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class ForgetPasswordOtpViewBody extends StatelessWidget {
  const ForgetPasswordOtpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Text(
            "please_enter_otp_code".tr(),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          12.height,
          Text(
            "please_enter_otp_code_desc".tr(),
            style: ThemeManager.getSubTextTheme(context),
          ),
          48.height,
          Pinput(
            length: 6,
            onCompleted: (value) {},
            onTapOutside: (event) {
              FocusScope.of(context).unfocus();
            },
            defaultPinTheme: PinTheme(
              width: context.responsiveHeight(56),
              height: context.responsiveHeight(56),
              margin: EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            submittedPinTheme: PinTheme(
              width: context.responsiveHeight(56),
              height: context.responsiveHeight(56),
              margin: EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: ColorManager.primary),
              ),
            ),
          ),
          48.height,
          PrimaryButton(
            text: "verify".tr(),
            onPressed: () {
              context.pushNamed(RouterPath.assignPasswordView);
            },
          ),
          24.height,
          TimerWidget(controller: TimerController(initialSeconds: 60)),
          TextButton(
            onPressed: () {},
            child: Text(
              "resend".tr(),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: ColorManager.primary,
                decoration: TextDecoration.underline,
                decorationColor: ColorManager.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
