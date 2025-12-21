import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/base_image_picker.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/core/widgets/fields/custom_drop_down.dart';
import 'package:fixon/core/widgets/fields/fake_field.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddNewCarViewBody extends StatelessWidget {
  const AddNewCarViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BaseImagePicker(
              types: [BaseImagePickerType.gallery],
              imageNumber: BaseImagePickerNumber.multiple,
              child: FakeField(
                prefixIcon: Icon(
                  Icons.image_outlined,
                  color: ColorManager.subText,
                ),
                hint: "إضافة صورة",
                label: "صورة السيارة",
              ),
            ),
            CustomTextField(hint: "الماركة", label: "الماركة"),
            CustomDropDown(
              items: List.generate(
                DateTime.now().year - 1800 + 1,
                (index) => CustomDropDownItem(
                  title: "${1800 + index}",
                  value: "${1800 + index}",
                ),
              ).reversed.toList(),
              hint: "قم باختيار سنة الصنع",
              label: "سنة الصنع",
              onChanged: (item) {},
            ),
            CustomDropDown(
              items: [
                CustomDropDownItem(
                  title: "ناقل حركة أوتوماتيكي",
                  value: "ناقل حركة أوتوماتيكي",
                ),
                CustomDropDownItem(
                  title: "ناقل حركة يدوي",
                  value: "ناقل حركة يدوي",
                ),
              ],
              hint: "قم باختيار ناقل الحركة",
              label: "ناقل الحركة",
              onChanged: (item) {},
            ),
            CustomTextField(
              hint: "12000",
              label: "عدد الكيلومترات",
              keyboardType: TextInputType.number,

              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(width: 1, height: 18, color: ColorManager.border),
                  8.width,
                  Text(
                    "km",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: ColorManager.subText,
                    ),
                  ),
                ],
              ).paddingHorizontal(12),
            ),
            CustomTextField(
              hint: "1.2",
              label: "سعة المحرك",
              keyboardType: TextInputType.number,

              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(width: 1, height: 18, color: ColorManager.border),
                  8.width,
                  Text(
                    "لتر",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: ColorManager.subText,
                    ),
                  ),
                ],
              ).paddingHorizontal(12),
            ),
            20.height,
            PrimaryButton(text: "confirm".tr()),
          ],
        ),
      ),
    );
  }
}
