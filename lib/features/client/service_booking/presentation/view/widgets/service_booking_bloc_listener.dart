import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/utiles/progress_helper.dart';
import 'package:fixon/core/utiles/toast_helper.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_booking/service_booking_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/service_booking/service_booking_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceBookingBlocListener extends StatelessWidget {
  const ServiceBookingBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ServiceBookingCubit, ServiceBookingState>(
      listenWhen: (previous, current) {
        return previous.serviceBookingStatus != current.serviceBookingStatus;
      },
      listener: (context, state) {
        switch (state.serviceBookingStatus) {
          case CubitState.success:
            ProgressHelper.hide();
            ToastHelper.showToast(
              state.message ?? '',
              contentType: ContentType.success,
            );
            context.pushNamed(
              RouterPath.bookingConfirmedView,
              arguments: {'id': state.bookingId, 'isPastBooking': false},
            );
            break;
          case CubitState.error:
            ProgressHelper.hide();
            ToastHelper.showToast(
              state.message ?? '',
              contentType: ContentType.failure,
            );
            break;
          case CubitState.loading:
            ProgressHelper.show();
            break;
          default:
            break;
        }
      },
      child: Container(),
    );
  }
}
