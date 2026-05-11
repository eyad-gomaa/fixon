import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/utiles/toast_helper.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/service_booking/data/models/service_booking_model.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_booking/service_booking_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_booking/service_booking_state.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/payment_method_option.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PreviewServicePaymentViewBody extends StatefulWidget {
  const PreviewServicePaymentViewBody({
    super.key,
    required this.serviceBooking,
  });
  final ServiceBookingModel serviceBooking;
  @override
  State<PreviewServicePaymentViewBody> createState() =>
      _PreviewServicePaymentViewBodyState();
}

class _PreviewServicePaymentViewBodyState
    extends State<PreviewServicePaymentViewBody> {
  final TextEditingController couponController = TextEditingController();
  String _selectedPaymentMethod = 'cash';
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ServiceBookingCubit, ServiceBookingState>(
      listener: (context, state) {
        if (state.getPaymentPreviewStatus == CubitState.error) {
          ToastHelper.showToast(
            state.message ?? '',
            contentType: ContentType.failure,
          );
        }
      },
      builder: (context, state) {
        return Skeletonizer(
          enabled: state.getPaymentPreviewStatus == CubitState.loading,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: ColorManager.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(10),
                  blurRadius: 16,
                  offset: Offset(0, 0),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomImage(image: Assets.icons.icBorderCar.path),
                      10.width,
                      Text(
                        "price_details".tr(),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  8.height,
                  // سعر الخدمة
                  Text(
                    "${"service_price".tr()} : ${state.paymentPreview?.price} ${"sr".tr()}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: ColorManager.secondaryText,
                    ),
                  ),
                  8.height,
                  Text(
                    "${"tax".tr()} : ${state.paymentPreview?.tax} ${"sr".tr()}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: ColorManager.secondaryText,
                    ),
                  ),
                  if (state.paymentPreview?.discount != null &&
                      state.paymentPreview?.discount != 0) ...[
                    8.height,
                    Text(
                      "${"copun".tr()} : -${state.paymentPreview?.discount} ${"sr".tr()}",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: ColorManager.secondaryText,
                      ),
                    ),
                  ],

                  8.height,
                  Text(
                    "${"total".tr()} : ${state.paymentPreview?.total} ${"sr".tr()}",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: ColorManager.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (state.paymentPreview?.discount != null &&
                      state.paymentPreview?.discount != 0) ...[
                    8.height,
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: ColorManager.primary),
                      ),
                      child: Row(
                        children: [
                          CustomImage(image: Assets.icons.icGift.path),
                          8.width,
                          Text(
                            "congratulations_for_discount".tr(),
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: ColorManager.primary),
                          ),
                        ],
                      ),
                    ),
                  ],
                  16.height,
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: BoxBorder.fromLTRB(
                              top: BorderSide(color: ColorManager.border),
                              bottom: BorderSide(color: ColorManager.border),
                              left: BorderSide.none,
                              right: BorderSide(color: ColorManager.border),
                            ),
                          ),
                          child: TextFormField(
                            controller: couponController,
                            decoration: InputDecoration(
                              hintText: "enter_coupon".tr(),
                              hintStyle: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: ColorManager.subText),
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Transform.translate(
                        offset: Offset(10, 0),
                        child: GestureDetector(
                          onTap: () {
                            if (couponController.text.isNotEmpty) {
                              context
                                  .read<ServiceBookingCubit>()
                                  .getPaymentPreview(
                                    serviceId: widget.serviceBooking.serviceId!,
                                    variantId: widget.serviceBooking.variantId,
                                    coupon: couponController.text,
                                  );
                              context.read<ServiceBookingCubit>().setCoupon(
                                couponController.text,
                              );
                            }
                          },
                          child: Container(
                            height: 44,
                            width: 90,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: ColorManager.primary,
                            ),
                            child: Center(
                              child: Text(
                                "apply".tr(),
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: ColorManager.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  20.height,
                  Row(
                    children: [
                      Icon(
                        Icons.account_balance_wallet_outlined,
                        color: ColorManager.secondaryText,
                        size: 22,
                      ),
                      8.width,

                      Text(
                        "select_payment_method".tr(),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  12.height,
                  PaymentMethodOption(
                    label: "payment_cash",
                    value: 'cash',
                    groupValue: _selectedPaymentMethod,
                    onTap: () =>
                        setState(() => _selectedPaymentMethod = 'cash'),
                  ),
                  12.height,
                  PaymentMethodOption(
                    label: "payment_credit_card",
                    value: 'credit_card',
                    groupValue: _selectedPaymentMethod,
                    onTap: () =>
                        setState(() => _selectedPaymentMethod = 'credit_card'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
