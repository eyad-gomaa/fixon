import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/utiles/cubit/base_bloc_consumer.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/dialogs/custom_dialog.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/features/shared/change_password/presentation/manager/change_password_cubit.dart';
import 'package:fixon/features/shared/change_password/presentation/manager/change_password_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordViewBody extends StatefulWidget {
  const ChangePasswordViewBody({super.key});

  @override
  State<ChangePasswordViewBody> createState() => _ChangePasswordViewBodyState();
}

class _ChangePasswordViewBodyState extends State<ChangePasswordViewBody> {
  late final TextEditingController oldPasswordController;
  late final TextEditingController newPasswordController;
  late final TextEditingController confirmNewPasswordController;

  @override
  void initState() {
    super.initState();
    oldPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
    confirmNewPasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BaseBlocConsumer<ChangePasswordCubit, ChangePasswordState>(
      onSuccess: (state) {
        context.pop();
        CustomDialog.showSuccessDialog(
          context: context,
          title: 'passwordChangedSuccessfully'.tr(),
          message: 'passwordChangedSuccessfullyDescription'.tr(),
        );
      },
      builder: (context, state) {
        return Column(
          spacing: 16,
          children: [
            10.height,
            CustomTextField(
              hint: "current_password".tr(),
              label: "current_password".tr(),
              isPassword: true,
              controller: oldPasswordController,
            ),
            CustomTextField(
              hint: "new_password".tr(),
              label: "new_password".tr(),
              isPassword: true,
              controller: newPasswordController,
            ),
            CustomTextField(
              hint: "confirm_new_password".tr(),
              label: "confirm_new_password".tr(),
              isPassword: true,
              controller: confirmNewPasswordController,
            ),
            5.height,
            PrimaryButton(
              text: "save_changes".tr(),
              onPressed: () {
                context.read<ChangePasswordCubit>().changePassword(
                  oldPasswordController.text,
                  newPasswordController.text,
                  confirmNewPasswordController.text,
                );
              },
            ),
          ],
        );
      },
    );
  }
}
