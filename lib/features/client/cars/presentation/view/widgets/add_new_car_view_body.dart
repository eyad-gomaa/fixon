import 'dart:developer';

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/utiles/error_helper.dart';
import 'package:fixon/core/utiles/progress_helper.dart';
import 'package:fixon/core/utiles/toast_helper.dart';
import 'package:fixon/core/widgets/base_image_picker.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/core/widgets/fields/custom_drop_down.dart';
import 'package:fixon/core/widgets/fields/fake_field.dart';
import 'package:fixon/features/client/cars/data/models/add_car_model.dart';
import 'package:fixon/features/client/cars/presentation/manager/cars_cubit/cars_cubit.dart';
import 'package:fixon/features/client/cars/presentation/manager/cars_cubit/cars_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddNewCarViewBody extends StatefulWidget {
  const AddNewCarViewBody({super.key});

  @override
  State<AddNewCarViewBody> createState() => _AddNewCarViewBodyState();
}

class _AddNewCarViewBodyState extends State<AddNewCarViewBody> {
  final TextEditingController imageController = TextEditingController();
  final TextEditingController brandController = TextEditingController();
  final TextEditingController manufactureYearController =
      TextEditingController();
  final TextEditingController transmissionController = TextEditingController();
  final TextEditingController mileageController = TextEditingController();
  final TextEditingController engineCapacityController =
      TextEditingController();

  @override
  void dispose() {
    super.dispose();
    imageController.dispose();
    brandController.dispose();
    manufactureYearController.dispose();
    transmissionController.dispose();
    mileageController.dispose();
    engineCapacityController.dispose();
  }

  bool validateForm() {
    if (imageController.text.isEmpty) {
      ToastHelper.showToast(
        "must_add_car_image".tr(),
        contentType: ContentType.warning,
      );
      return false;
    }
    if (brandController.text.isEmpty) {
      ToastHelper.showToast(
        "must_add_brand".tr(),
        contentType: ContentType.warning,
      );
      return false;
    }
    if (manufactureYearController.text.isEmpty) {
      ToastHelper.showToast(
        "must_add_manufacture_year".tr(),
        contentType: ContentType.warning,
      );
      return false;
    }
    if (transmissionController.text.isEmpty) {
      ToastHelper.showToast(
        "must_add_transmission".tr(),
        contentType: ContentType.warning,
      );
      return false;
    }
    if (mileageController.text.isEmpty) {
      ToastHelper.showToast(
        "must_add_mileage".tr(),
        contentType: ContentType.warning,
      );
      return false;
    }
    if (engineCapacityController.text.isEmpty) {
      ToastHelper.showToast(
        "must_add_engine_capacity".tr(),
        contentType: ContentType.warning,
      );
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CarsCubit, CarsState>(
      listenWhen: (previous, current) {
        return previous.addCarState != current.addCarState;
      },
      listener: (context, state) {
        if (state.addCarState == CubitState.loading) {
          ProgressHelper.show();
        }
        if (state.addCarState == CubitState.success) {
          log('test rebuild');
          ProgressHelper.hide();

          Navigator.pop(context, true);
          // CustomDialog.showSuccessDialog(
          //   context: context,
          //   title: "car_added_successfully".tr(),
          //   message: "car_added_successfully_description".tr(),
          // );
        }
        if (state.addCarState == CubitState.error) {
          ProgressHelper.hide();
          ErrorHelper.showErrorDialog(message: state.message ?? '');
        }
      },
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BaseImagePicker(
                  types: [
                    BaseImagePickerType.gallery,
                    BaseImagePickerType.camera,
                  ],
                  imageNumber: BaseImagePickerNumber.single,
                  child: FakeField(
                    prefixIcon: Icon(
                      Icons.image_outlined,
                      color: ColorManager.subText,
                    ),
                    hint: "add_image".tr(),
                    label: "car_image".tr(),
                  ),
                  onImagePicked: (value) {
                    if (value.isNotEmpty) {
                      setState(() {
                        imageController.text = value.first;
                      });
                    } else {
                      setState(() {
                        imageController.text = "";
                      });
                    }
                  },
                ),
                CustomTextField(
                  hint: "brand".tr(),
                  label: "brand".tr(),
                  controller: brandController,
                ),
                CustomDropDown(
                  value: manufactureYearController.text,
                  items: List.generate(
                    DateTime.now().year - 1800 + 1,
                    (index) => CustomDropDownItem(
                      title: "${1800 + index}",
                      value: "${1800 + index}",
                    ),
                  ).reversed.toList(),
                  hint: "select_manufacture_year".tr(),
                  label: "manufacture_year".tr(),
                  onChanged: (item) {
                    setState(() {
                      manufactureYearController.text = item.value;
                    });
                  },
                ),
                CustomDropDown(
                  value: transmissionController.text == "automatic"
                      ? "transmission_automatic".tr()
                      : transmissionController.text == "manual"
                      ? "transmission_manual".tr()
                      : "",
                  items: [
                    CustomDropDownItem(
                      title: "transmission_automatic".tr(),
                      value: "automatic",
                    ),
                    CustomDropDownItem(
                      title: "transmission_manual".tr(),
                      value: "manual",
                    ),
                  ],

                  hint: "select_transmission".tr(),
                  label: "transmission".tr(),
                  onChanged: (item) {
                    setState(() {
                      transmissionController.text = item.value;
                    });
                  },
                ),
                CustomTextField(
                  hint: "12000",
                  label: "mileage_count".tr(),
                  keyboardType: TextInputType.number,
                  controller: mileageController,
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 1,
                        height: 18,
                        color: ColorManager.border,
                      ),
                      8.width,
                      Text(
                        "km".tr(),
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
                  label: "engine_capacity".tr(),
                  keyboardType: TextInputType.number,
                  controller: engineCapacityController,
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 1,
                        height: 18,
                        color: ColorManager.border,
                      ),
                      8.width,
                      Text(
                        "liter".tr(),
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontWeight: FontWeight.bold,
                          color: ColorManager.subText,
                        ),
                      ),
                    ],
                  ).paddingHorizontal(12),
                ),
                20.height,
                PrimaryButton(
                  text: "confirm".tr(),
                  onPressed: () {
                    if (validateForm()) {
                      context.read<CarsCubit>().addCar(
                        AddCarModel(
                          image: imageController.text,
                          brand: brandController.text,
                          manufactureYear: int.parse(
                            manufactureYearController.text,
                          ),
                          transmission: transmissionController.text,
                          mileage: int.parse(mileageController.text),
                          engineCapacity: engineCapacityController.text,
                        ),
                      );
                    }
                  },
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }
}
