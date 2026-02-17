import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/base_bloc_consumer.dart';
import 'package:fixon/core/utiles/methods.dart';
import 'package:fixon/core/utiles/toast_helper.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/shared/auth/data/models/otp_view_arguments.dart';
import 'package:fixon/features/shared/auth/presentation/manager/sign_up_cubit/sign_up_cubit.dart';
import 'package:fixon/features/shared/auth/presentation/manager/sign_up_cubit/sign_up_state.dart';
import 'package:fixon/features/shared/auth/presentation/view/sign_in/widgets/sign_in_view_body.dart';
import 'package:fixon/features/shared/auth/presentation/view/social/social_login.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
            SignUpForm(),
            SocialLogin(),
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

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  late final GlobalKey<FormState> formKey;
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;
  late final TextEditingController countryCodeController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  late bool agreeToTermsOfServiceAndPrivacyPolicy;
  @override
  void initState() {
    super.initState();
    formKey = GlobalKey<FormState>();
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    countryCodeController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();

    agreeToTermsOfServiceAndPrivacyPolicy = false;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    countryCodeController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseBlocConsumer<SignUpCubit, SignUpState>(
      onSuccess: (state) => context.pushNamed(
        RouterPath.oOtpView,
        arguments: OtpViewArguments(
          type: OtpViewType.createAccount,
          phone: Methods.formatNumber(
            countryCodeController.text,
            phoneController.text,
          ),
        ),
      ),
      builder: (context, state) {
        return Form(
          key: formKey,
          child: Column(
            children: [
              CustomTextField(
                hint: "full_name".tr(),
                label: "full_name".tr(),
                controller: nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "name_is_required".tr();
                  }
                  return null;
                },
              ),
              12.height,
              CustomTextField(
                hint: "email".tr(),
                label: "email".tr(),
                controller: emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "email_is_required".tr();
                  }
                  return null;
                },
              ),
              12.height,
              CustomTextField(
                hint: "phone".tr(),
                label: "phone".tr(),
                keyboardType: TextInputType.phone,
                controller: phoneController,
                countryCodeController: countryCodeController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "phone_is_required".tr();
                  }
                  return null;
                },
              ),
              12.height,
              CustomTextField(
                hint: "password".tr(),
                label: "password".tr(),
                isPassword: true,
                controller: passwordController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "password_is_required".tr();
                  }
                  return null;
                },
              ),
              12.height,
              CustomTextField(
                hint: "confirm_password".tr(),
                label: "confirm_password".tr(),
                isPassword: true,
                controller: confirmPasswordController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "confirm_password_is_required".tr();
                  }
                  if (value != passwordController.text) {
                    return "passwords_do_not_match".tr();
                  }
                  return null;
                },
              ),
              12.height,
              Row(
                children: [
                  Checkbox(
                    value: agreeToTermsOfServiceAndPrivacyPolicy,
                    onChanged: (value) {
                      setState(() {
                        agreeToTermsOfServiceAndPrivacyPolicy = value ?? false;
                      });
                    },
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
              PrimaryButton(
                text: "sign_up".tr(),
                onPressed: () {
                  if (!agreeToTermsOfServiceAndPrivacyPolicy) {
                    ToastHelper.showToast(
                      contentType: ContentType.warning,
                      "you_must_agree_to_the_terms_and_conditions".tr(),
                    );
                    return;
                  }
                  if (formKey.currentState!.validate()) {
                    context.read<SignUpCubit>().signUp(
                      nameController.text,
                      emailController.text,
                      countryCodeController.text,
                      phoneController.text,
                      passwordController.text,
                      confirmPasswordController.text,
                    );
                  }
                },
              ),
              24.height,
            ],
          ),
        );
      },
    );
  }
}
