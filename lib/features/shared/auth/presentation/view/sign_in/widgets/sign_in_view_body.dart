import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/constants/keys.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/local_storage_manager/secure_storage_helper.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/utiles/cubit/base_bloc_consumer.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/shared/auth/data/models/otp_view_arguments.dart';
import 'package:fixon/features/shared/auth/presentation/manager/sign_in_cubit/sign_in_cubit.dart';
import 'package:fixon/features/shared/auth/presentation/manager/sign_in_cubit/sign_in_state.dart';
import 'package:fixon/features/shared/auth/presentation/view/social/social_login.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInViewBody extends StatelessWidget {
  const SignInViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedUserType = getIt<SharedPrefsHelper>().getString(
      Keys.userType,
    );
    final isTechnicianFlow = selectedUserType == UserType.technician.name;

    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: IconButton(
                onPressed: () {
                  context.pushNamedAndRemoveUntil(
                    RouterPath.userTypeView,
                    predicate: (_) => false,
                  );
                },
                icon: Icon(Icons.arrow_forward_ios_outlined),
              ),
            ),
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
            SignInForm(),
            if (!isTechnicianFlow) ...[
              32.height,
              SocialLogin(),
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
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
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
          ],
        ),
      ),
    );
  }
}

class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController(
    text: kDebugMode ? '01227223479' : '',
  );
  final TextEditingController passwordController = TextEditingController(
    text: kDebugMode ? 'H123456h@' : '',
  );
  final TextEditingController countryCodeController = TextEditingController(
    text: kDebugMode ? '+20' : '',
  );
  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    countryCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseBlocConsumer<SignInCubit, SignInState>(
      onSuccess: (state) async {
        if (state.signInModel?.isVerified == true) {
          getIt<SecureStorageHelper>().setString(
            Keys.token,
            state.signInModel?.token ?? '',
          );
          getIt<SecureStorageHelper>().setString(
            Keys.userType,
            state.signInModel?.user.type?.name ?? '',
          );
          getIt<SharedPrefsHelper>().setBool(Keys.isGuest, false);
          if (state.signInModel?.user.type == UserType.client) {
            context.pushNamed(RouterPath.clientBottomNavBar);
          } else {
            context.pushNamed(RouterPath.technicanBottomNavBar);
          }
        } else {
          context.pushNamed(
            RouterPath.oOtpView,
            arguments: OtpViewArguments(
              type: OtpViewType.verifyPhone,
              phone: state.signInModel?.user.phone,
            ),
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: formKey,
          child: Column(
            children: [
              CustomTextField(
                hint: "phone".tr(),
                label: "phone".tr(),
                controller: phoneController,
                keyboardType: TextInputType.phone,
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
              PrimaryButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    context.read<SignInCubit>().signIn(
                      countryCodeController.text,
                      phoneController.text,
                      passwordController.text,
                    );
                  }
                },
                text: "sign_in".tr(),
              ),
            ],
          ),
        );
      },
    );
  }
}
