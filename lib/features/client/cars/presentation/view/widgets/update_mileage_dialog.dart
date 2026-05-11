import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/icon_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/utiles/progress_helper.dart';
import 'package:fixon/core/utiles/toast_helper.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/cars/presentation/manager/car_details_cubit/car_details_cubit.dart';
import 'package:fixon/features/client/cars/presentation/manager/car_details_cubit/car_details_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateMileageDialog extends StatefulWidget {
  const UpdateMileageDialog({super.key, required this.carId});

  final int carId;

  static Future<void> show({
    required BuildContext context,
    required int carId,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => BlocProvider.value(
        value: context.read<CarDetailsCubit>(),
        child: UpdateMileageDialog(carId: carId),
      ),
    );
  }

  @override
  State<UpdateMileageDialog> createState() => _UpdateMileageDialogState();
}

class _UpdateMileageDialogState extends State<UpdateMileageDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CarDetailsCubit, CarDetailsState>(
      listenWhen: (prev, curr) =>
          prev.updateMileageStatus != curr.updateMileageStatus,
      listener: (context, state) {
        switch (state.updateMileageStatus) {
          case CubitState.loading:
            ProgressHelper.show();
            break;
          case CubitState.success:
            ProgressHelper.hide();
            Navigator.of(context).pop();
            ToastHelper.showToast(
              'mileage_updated_successfully'.tr(),
              contentType: ContentType.success,
            );
            // refresh car details
            context.read<CarDetailsCubit>().getCarDetails(widget.carId);
            break;
          case CubitState.error:
            ProgressHelper.hide();
            ToastHelper.showToast(
              state.message ?? '',
              contentType: ContentType.failure,
            );
            break;
          default:
            break;
        }
      },
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // العنوان
              Row(
                children: [
                  CustomImage(image: IconManager.cartravel),
                  8.width,

                  Text(
                    'update_kilometer_counter'.tr(),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              20.height,
              // حقل الإدخال
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: ColorManager.border),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                          ),
                          hintText: '0',
                          hintStyle: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: ColorManager.subText),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          right: BorderSide(color: ColorManager.border),
                        ),
                      ),
                      child: Text(
                        'km'.tr(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: ColorManager.subText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              20.height,
              PrimaryButton(
                text: 'update'.tr(),
                onPressed: () {
                  final value = int.tryParse(_controller.text);
                  if (value != null && value > 0) {
                    context.read<CarDetailsCubit>().updateMileage(
                      carId: widget.carId,
                      mileage: value,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
