import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/utiles/progress_helper.dart';
import 'package:fixon/core/utiles/toast_helper.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/features/client/service_booking/data/repos/booking_details_repo.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/rating_cubit/rating_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/rating_cubit/rating_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RatingDialog extends StatelessWidget {
  const RatingDialog({super.key, required this.serviceBookingId});

  final int serviceBookingId;

  static Future<void> show({
    required BuildContext context,
    required int serviceBookingId,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => BlocProvider(
        create: (_) =>
            RatingCubit(bookingDetailsRepo: getIt<BookingDetailsRepo>()),
        child: RatingDialog(serviceBookingId: serviceBookingId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RatingCubit, RatingState>(
      listenWhen: (prev, curr) => prev.ratingStatus != curr.ratingStatus,
      listener: (context, state) {
        switch (state.ratingStatus) {
          case CubitState.loading:
            ProgressHelper.show();
            break;
          case CubitState.success:
            ProgressHelper.hide();
            Navigator.of(context).pop();
            ToastHelper.showToast(
              'rating_success'.tr(),
              contentType: ContentType.success,
            );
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
          child: BlocBuilder<RatingCubit, RatingState>(
            builder: (context, state) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'rate_service'.tr(),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  8.height,
                  Text(
                    'rate_service_description'.tr(),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: ColorManager.subText,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  20.height,
                  // النجوم
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      final starIndex = index + 1;
                      return GestureDetector(
                        onTap: () {
                          context.read<RatingCubit>().selectStars(starIndex);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(
                            starIndex <= state.selectedStars
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: starIndex <= state.selectedStars
                                ? Colors.amber
                                : ColorManager.border,
                            size: 40,
                          ),
                        ),
                      );
                    }),
                  ),
                  20.height,
                  // زرار الإرسال - مقفول لو مفيش نجوم
                  PrimaryButton(
                    text: 'send'.tr(),
                    isDisabled: state.selectedStars == 0,
                    onPressed: state.selectedStars > 0
                        ? () {
                            context.read<RatingCubit>().submitRating(
                              serviceBookingId: serviceBookingId,
                            );
                          }
                        : null,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
