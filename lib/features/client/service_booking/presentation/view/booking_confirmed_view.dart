import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/icon_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/core/widgets/custom_error_widget.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/service_booking/data/models/booking_details_model.dart';
import 'package:fixon/features/client/service_booking/data/repos/booking_details_repo.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/booking_details_cubit/booking_details_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/booking_details_cubit/booking_details_state.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/booking_status_step.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/rating_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BookingConfirmedView extends StatelessWidget {
  const BookingConfirmedView({
    super.key,
    required this.id,
    this.isPastBooking = false,
  });

  final int id;
  final bool isPastBooking;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BookingDetailsCubit(bookingDetailsRepo: getIt<BookingDetailsRepo>())
            ..getBookingDetails(id),
      child: Scaffold(
        appBar: CustomAppBar(title: "service_details".tr()),
        body: BlocBuilder<BookingDetailsCubit, BookingDetailsState>(
          builder: (context, state) {
            if (state.status == CubitState.error) {
              return CustomErrorWidget(
                onRetry: () {
                  context.read<BookingDetailsCubit>().getBookingDetails(id);
                },
                errorTitle: "error_loading_booking_details".tr(),
                errorMessage: state.message ?? "",
              );
            }

            final details = state.status == CubitState.loading
                ? BookingDetailsModel.dummy()
                : state.bookingDetails;

            return Skeletonizer(
              enabled: state.status == CubitState.loading,
              child: RefreshIndicator(
                onRefresh: () async {
                  context.read<BookingDetailsCubit>().getBookingDetails(id);
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // بطاقة معلومات الخدمة
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: ColorManager.white,
                          border: Border.all(color: ColorManager.border),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(8),
                              blurRadius: 12,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CustomImage(
                                  image: details?.serviceIcon ?? '',
                                  height: 40,
                                  width: 40,
                                  clipType: ClipType.circle,
                                  fit: BoxFit.cover,
                                ),
                                8.width,
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "${"service_name_label".tr()} ",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                      TextSpan(
                                        text: details?.serviceName ?? '',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: ColorManager.secondaryText,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            if (details?.serviceVariantName != null) ...[
                              10.height,
                              Row(
                                children: [
                                  CustomImage(
                                    image: IconManager.toolsfolder,
                                    height: 20,
                                    width: 20,
                                  ),
                                  6.width,
                                  Text.rich(
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                              "${"service_variant_label".tr()} ",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                        TextSpan(
                                          text:
                                              details?.serviceVariantName ?? '',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                color:
                                                    ColorManager.secondaryText,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],

                            12.height,

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // date + time in one row
                                      Row(
                                        children: [
                                          CustomImage(
                                            image: IconManager.clock,
                                            height: 20,
                                            width: 20,
                                          ),
                                          6.width,
                                          Text(
                                            details?.serviceDate ?? '',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                          10.width,
                                          Row(
                                            children: [
                                              Text(
                                                details?.serviceTime ?? '',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium
                                                    ?.copyWith(
                                                      color: ColorManager
                                                          .secondaryText,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (details?.mileage != null)
                                  Text(
                                    "at_km".tr(
                                      args: [details!.mileage!.toString()],
                                    ),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: ColorManager.secondaryText,
                                        ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      20.height,

                      // Timeline
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: ColorManager.white,
                          border: Border.all(
                            color: ColorManager.primary.withAlpha(80),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(8),
                              blurRadius: 12,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            BookingStatusStep(
                              title: "booking_status_requested".tr(),
                              date: details?.timeline.requestStep.date,
                              time: details?.timeline.requestStep.time,
                              isCompleted:
                                  details?.timeline.requestStep.isCompleted ??
                                  false,
                              isLast: false,
                            ),
                            BookingStatusStep(
                              title: "booking_status_assigned".tr(),
                              date: details?.timeline.assignStep.date,
                              time: details?.timeline.assignStep.time,
                              isCompleted:
                                  details?.timeline.assignStep.isCompleted ??
                                  false,
                              isLast: false,
                            ),
                            BookingStatusStep(
                              title: "booking_status_on_the_way".tr(),
                              date: details?.timeline.onTheWayStep.date,
                              time: details?.timeline.onTheWayStep.time,
                              isCompleted:
                                  details?.timeline.onTheWayStep.isCompleted ??
                                  false,
                              isLast: false,
                              showTechnicianIcon: true,
                            ),
                            BookingStatusStep(
                              title: "booking_status_arrived".tr(),
                              date: details?.timeline.arrivalStep.date,
                              time: details?.timeline.arrivalStep.time,
                              isCompleted:
                                  details?.timeline.arrivalStep.isCompleted ??
                                  false,
                              isLast: false,
                            ),
                            BookingStatusStep(
                              title: "booking_status_completed".tr(),
                              date: details?.timeline.completedStep.date,
                              time: details?.timeline.completedStep.time,
                              isCompleted:
                                  details?.timeline.completedStep.isCompleted ??
                                  false,
                              isLast: true,
                            ),
                          ],
                        ),
                      ),

                      if (isPastBooking) 100.height,
                    ],
                  ),
                ),
              ),
            );
          },
        ),

        bottomNavigationBar: isPastBooking
            ? BlocBuilder<BookingDetailsCubit, BookingDetailsState>(
                builder: (context, state) {
                  return SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          PrimaryButton(
                            text: "technical_condition_of_car".tr(),
                            onPressed: () {
                              context.pushNamed(
                                RouterPath.technicalConditionView,
                                arguments: state.bookingDetails?.id,
                              );
                            },
                          ),
                          12.height,
                          SecondaryButton(
                            text: "rate_service".tr(),
                            onPressed: () {
                              RatingDialog.show(
                                context: context,
                                serviceBookingId:
                                    state.bookingDetails?.id ?? id,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )
            : null,
      ),
    );
  }
}
