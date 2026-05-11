import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/service_booking/data/models/service_booking_model.dart';
import 'package:fixon/features/client/service_booking/data/repos/service_repo.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_booking/service_booking_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/preview_service_payment_view_body.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/service_booking_bloc_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PreviewServicePayment extends StatelessWidget {
  const PreviewServicePayment({super.key, required this.serviceBooking});

  final ServiceBookingModel serviceBooking;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ServiceBookingCubit(getIt<ServiceRepo>())
        ..getPaymentPreview(
          serviceId: serviceBooking.serviceId!,
          variantId: serviceBooking.variantId,
        ),
      lazy: false,
      child: Stack(
        children: [
          Scaffold(
            appBar: CustomAppBar(title: "payment".tr()),
            body: PreviewServicePaymentViewBody(serviceBooking: serviceBooking),
            bottomNavigationBar: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Builder(
                  builder: (context) {
                    return PrimaryButton(
                      text: "confirm_payment".tr(),
                      onPressed: () {
                        final coupon = context
                            .read<ServiceBookingCubit>()
                            .state
                            .coupon;
                        context.read<ServiceBookingCubit>().serviceBooking(
                          serviceBookingModel: serviceBooking.copyWith(
                            coupon: coupon,
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),

          /// listeners
          const ServiceBookingBlocListener(),

          // const AnotherBlocListener(),
          // const SocketBlocListener(),
        ],
      ),
    );
  }
}
