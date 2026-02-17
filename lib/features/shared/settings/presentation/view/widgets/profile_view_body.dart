import 'dart:developer' as AppLogger;

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/utiles/error_helper.dart';
import 'package:fixon/core/utiles/progress_helper.dart';
import 'package:fixon/core/utiles/toast_helper.dart';
import 'package:fixon/core/widgets/base_image_picker.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_cubit.dart';
import 'package:fixon/features/shared/auth/data/models/otp_view_arguments.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';
import 'package:fixon/features/shared/change_password/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:fixon/features/shared/change_password/presentation/manager/profile_cubit/profile_state.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class ProfileViewBody extends StatefulWidget {
  const ProfileViewBody({super.key, required this.userData});
  final AuthUser userData;

  @override
  State<ProfileViewBody> createState() => _ProfileViewBodyState();
}

class _ProfileViewBodyState extends State<ProfileViewBody> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  String? photo;
  String? editedName;
  String? editedEmail;
  String? editedPhone;
  String? editedPhoto;
  @override
  void initState() {
    super.initState();
    nameController.text = widget.userData.name ?? "";
    emailController.text = widget.userData.email ?? "";
    phoneController.text = widget.userData.phone ?? "";
    photo = widget.userData.photo;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        AppLogger.log(
          'state.updateUserDataStatus: ${state.updateUserDataStatus}',
        );
        if (state.updateUserDataStatus == CubitState.loading) {
          ProgressHelper.show();
        } else if (state.updateUserDataStatus == CubitState.error) {
          ProgressHelper.hide();
          ErrorHelper.showErrorDialog(message: state.message ?? '');
        } else if (state.updateUserDataStatus == CubitState.success) {
          ProgressHelper.hide();
          if (editedPhone != null) {
            context.pushReplacementNamed(
              RouterPath.oOtpView,
              arguments: OtpViewArguments(
                type: OtpViewType.changePhoneNumber,
                phone: editedPhone!,
              ),
            );
          } else {
            context.pop();
            ToastHelper.showToast(
              "profileUpdatedSuccessfully".tr(),
              contentType: ContentType.success,
            );
          }
        }
      },
      child: SingleChildScrollView(
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                CustomImage(
                  image: photo ?? "",
                  height: 110,
                  width: 110,
                  clipType: ClipType.circle,
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: BaseImagePicker(
                    types: [
                      BaseImagePickerType.camera,
                      BaseImagePickerType.gallery,
                    ],
                    imageNumber: BaseImagePickerNumber.single,
                    withReplaceChild: false,
                    onImagePicked: (paths) {
                      photo = paths.first;
                      editedPhoto = paths.first;
                      setState(() {});
                    },
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: ColorManager.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        TablerIcons.edit,
                        color: ColorManager.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            CustomTextField(
              hint: "full_name".tr(),
              label: "full_name".tr(),
              controller: nameController,
              onChanged: (value) {
                editedName = value;
              },
            ),
            CustomTextField(
              hint: "email".tr(),
              label: "email".tr(),
              controller: emailController,
              onChanged: (value) {
                editedEmail = value;
              },
            ),
            CustomTextField(
              hint: "phone".tr(),
              label: "phone".tr(),
              controller: phoneController,
              onChanged: (value) {
                editedPhone = value;
              },
            ),
            10.height,
            PrimaryButton(
              text: "save".tr(),
              onPressed: () {
                context.read<ProfileCubit>().updateUserData(
                  user: AuthUser(
                    name: editedName,
                    email: editedEmail,
                    phone: editedPhone,
                    photo: editedPhoto,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
