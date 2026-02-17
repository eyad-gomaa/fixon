import 'dart:developer' as AppLogger;

import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/base_bloc_consumer.dart';
import 'package:fixon/core/utiles/toast_helper.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/features/shared/auth/data/models/otp_view_arguments.dart';
import 'package:fixon/features/shared/auth/presentation/manager/otp_cubit/otp_cubit.dart';
import 'package:fixon/features/shared/auth/presentation/manager/otp_cubit/otp_state.dart';
import 'package:fixon/features/shared/auth/presentation/view/forget_password/widgets/timer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';

class OtpViewBody extends StatefulWidget {
  const OtpViewBody({super.key, required this.arguments});
  final OtpViewArguments arguments;

  @override
  State<OtpViewBody> createState() => _OtpViewBodyState();
}

class _OtpViewBodyState extends State<OtpViewBody> {
  @override
  void initState() {
    super.initState();
    if (widget.arguments.type == OtpViewType.verifyPhone ||
        widget.arguments.type == OtpViewType.forgetPassword) {
      context.read<OtpCubit>().sendOtp(widget.arguments.phone ?? '');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          40.height,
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
          VerifyOtpForm(arguments: widget.arguments),
        ],
      ),
    );
  }
}

class VerifyOtpForm extends StatefulWidget {
  const VerifyOtpForm({super.key, required this.arguments});
  final OtpViewArguments arguments;

  @override
  State<VerifyOtpForm> createState() => _VerifyOtpFormState();
}

class _VerifyOtpFormState extends State<VerifyOtpForm> {
  late final TextEditingController otpController;
  late final TimerController timerController;
  late final GlobalKey<FormState> formKey;
  bool allowResend = false;
  @override
  void initState() {
    super.initState();
    otpController = TextEditingController();
    timerController = TimerController(initialSeconds: 60);
    formKey = GlobalKey<FormState>();
  }

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseBlocConsumer<OtpCubit, OtpState>(
      showProgress: false,
      onSuccess: (state) {
        if (widget.arguments.type == OtpViewType.createAccount) {
          context.pushNamedAndRemoveUntil(
            RouterPath.clientBottomNavBar,
            predicate: (route) => false,
          );
        } else if (widget.arguments.type == OtpViewType.verifyPhone) {
          // context.pushNamed(RouterPath.homeView);
        } else if (widget.arguments.type == OtpViewType.forgetPassword) {
          AppLogger.log('forgetPassword phone: ${widget.arguments.phone}');
          // context.pushNamed(
          //   RouterPath.resetPasswordView,
          //   arguments: widget.arguments.phone,
          // );
        } else if (widget.arguments.type == OtpViewType.changePhoneNumber) {
          ToastHelper.showToast("phoneChangedSuccessfully".tr());
          context.pop();
        }
      },
      builder: (context, state) {
        return Form(
          key: formKey,
          child: Column(
            children: [
              Pinput(
                length: 6,
                controller: otpController,
                onCompleted: (value) {
                  verifyOtp();
                  FocusScope.of(context).unfocus();
                },
                onTapOutside: (event) {
                  FocusScope.of(context).unfocus();
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "otpIsRequired".tr();
                  }
                  return null;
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
                  if (formKey.currentState!.validate()) {
                    verifyOtp();
                  }
                },
              ),
              24.height,
              TimerWidget(
                controller: timerController,
                onTimerFinished: (allowResend) {
                  this.allowResend = allowResend;
                  setState(() {});
                },
              ),
              TextButton(
                onPressed: () {
                  if (allowResend) {
                    timerController.resetTimer();
                    if (widget.arguments.type ==
                        OtpViewType.changePhoneNumber) {
                      context.read<OtpCubit>().sendChangePhoneNumberOtp(
                        widget.arguments.phone ?? '',
                      );
                    } else {
                      context.read<OtpCubit>().sendOtp(
                        widget.arguments.phone ?? '',
                      );
                    }
                  }
                },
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
      },
    );
  }

  void verifyOtp() {
    AppLogger.log('verifyOtpType: ${widget.arguments.type}');
    switch (widget.arguments.type) {
      case OtpViewType.changePhoneNumber:
        context.read<OtpCubit>().vrifyChangePhoneNumber(
          otpController.text,
          widget.arguments.phone ?? '',
        );
        break;
      case OtpViewType.forgetPassword:
        context.read<OtpCubit>().verifyForgetPasswordOtp(
          otpController.text,
          widget.arguments.phone ?? '',
        );
        break;
      default:
        context.read<OtpCubit>().verifyOtp(
          otpController.text,
          widget.arguments.phone ?? '',
        );
        break;
    }
  }
}
