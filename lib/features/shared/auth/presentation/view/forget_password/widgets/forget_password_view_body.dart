import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/features/shared/auth/data/models/otp_view_arguments.dart';
import 'package:flutter/material.dart';

class ForgetPasswordViewBody extends StatelessWidget {
  const ForgetPasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Column(
            children: [
              Text(
                "do_you_forget_your_password".tr(),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              12.height,
              Text(
                "do_you_forget_your_password_desc".tr(),
                style: ThemeManager.getSubTextTheme(context),
                textAlign: TextAlign.center,
              ),
              64.height,
              CustomTextField(
                hint: "phone".tr(),
                label: "phone".tr(),
                keyboardType: TextInputType.phone,
              ),
              56.height,
              PrimaryButton(
                text: "send".tr(),
                onPressed: () {
                  context.pushNamed(
                    RouterPath.oOtpView,
                    arguments: OtpViewArguments(
                      type: OtpViewType.verifyPhone,
                      phone: "",
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
