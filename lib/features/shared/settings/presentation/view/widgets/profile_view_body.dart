import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/base_image_picker.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: 16,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              CustomImage(
                image: Assets.images.logoPng.path,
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
                    print(paths);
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
          CustomTextField(hint: "full_name".tr(), label: "full_name".tr()),
          CustomTextField(hint: "email".tr(), label: "email".tr()),
          CustomTextField(hint: "phone".tr(), label: "phone".tr()),
          10.height,
          PrimaryButton(text: "save".tr(), onPressed: () {}),
        ],
      ),
    );
  }
}
