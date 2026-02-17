import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/utiles/error_helper.dart';
import 'package:fixon/core/utiles/progress_helper.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/features/shared/auth/data/models/otp_view_arguments.dart';
import 'package:fixon/features/shared/auth/presentation/manager/social_login.dart/social_login_cubit.dart';
import 'package:fixon/features/shared/auth/presentation/manager/social_login.dart/social_login_state.dart';
import 'package:fixon/features/shared/auth/presentation/view/otp/widgets/otp_view_body.dart';
import 'dart:developer' as developer;

class AddPhoneViewBody extends StatefulWidget {
  const AddPhoneViewBody({super.key, required this.socialLoginCubit});
  final SocialLoginCubit socialLoginCubit;
  @override
  State<AddPhoneViewBody> createState() => _AddPhoneViewBodyState();
}

class _AddPhoneViewBodyState extends State<AddPhoneViewBody> {
  late final TextEditingController phoneController;
  late final TextEditingController countryCodeController;
  @override
  void initState() {
    super.initState();

    phoneController = TextEditingController();
    countryCodeController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SocialLoginCubit, SocialLoginState>(
      listener: (context, state) {
        if (state.addPhoneStatus == CubitState.loading) {
          ProgressHelper.show();
        } else if (state.addPhoneStatus == CubitState.success) {
          ProgressHelper.hide();
          final phoneNumber =
              "${countryCodeController.text}${phoneController.text}";
          context.pushNamed(
            RouterPath.oOtpView,
            arguments: OtpViewArguments(
              phone: phoneNumber,
              type: OtpViewType.createAccount,
            ),
          );
        } else if (state.addPhoneStatus == CubitState.error) {
          developer.log(
            'AddPhoneViewBody: Error occurred - ${state.message}',
            name: 'AddPhoneViewBody',
          );
          ProgressHelper.hide();
          ErrorHelper.showErrorDialog(message: state.message ?? '');
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            MainHeadingAndDescreption(
              title: "addPhone".tr(),
              description: "addPhoneDescription".tr(),
            ),
            20.height,
            CustomTextField(
              label: "phone".tr(),
              hint: "phone".tr(),
              prefixIcon: Icon(Icons.phone_outlined),
              keyboardType: TextInputType.phone,
              controller: phoneController,
              countryCodeController: countryCodeController,
            ),
            30.height,
            PrimaryButton(
              text: "next".tr(),
              onPressed: () {
                final phoneNumber =
                    "${countryCodeController.text}${phoneController.text}";
                final token =
                    widget.socialLoginCubit.state.signInModel?.token ?? '';
                context.read<SocialLoginCubit>().addPhone(phoneNumber, token);
              },
            ),
          ],
        );
      },
    );
  }
}

class MainHeadingAndDescreption extends StatelessWidget {
  const MainHeadingAndDescreption({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),
        Text(
          description,
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            color: Colors.black.withValues(alpha: 0.4),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
