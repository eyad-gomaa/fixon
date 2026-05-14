import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/dialogs/custom_dialog.dart';
import 'package:fixon/core/widgets/painters/dotted_border_painter.dart';
import 'package:fixon/features/client/cars/presentation/manager/cars_cubit/cars_cubit.dart';
import 'package:fixon/features/client/cars/presentation/manager/cars_cubit/cars_state.dart';
import 'package:fixon/features/client/home/data/models/car_model.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/select_car_cubit/select_car_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/select_car_cubit/select_car_state.dart';
import 'package:fixon/features/client/service_booking/presentation/view/widgets/select_car_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SelectCarViewBody extends StatelessWidget {
  const SelectCarViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectCarCubit, SelectCarState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () async {
                    final result = await context.pushNamed(
                      RouterPath.addNewCarView,
                      arguments: context.read<CarsCubit>(),
                    );
                    if (result == true && context.mounted) {
                      context.read<CarsCubit>().getMyCars();
                      CustomDialog.showSuccessDialog(
                        context: context,
                        title: "car_added_successfully".tr(),
                        message: "car_added_successfully_description".tr(),
                      );
                    }
                  },
                  child: CustomPaint(
                    painter: DottedBorderPainter(
                      color: ColorManager.primary,
                      strokeWidth: 2,
                      dashLength: 4,
                      dashSpace: 4,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 38,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            TablerIcons.circle_plus,
                            size: 24,
                            color: ColorManager.primary,
                          ),
                          8.width,
                          Text(
                            "add_new_vehicle".tr(),
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: ThemeManager.getSecondaryTextColor(
                                    context,
                                  ),
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                16.height,
                BlocBuilder<CarsCubit, CarsState>(
                  builder: (context, state) {
                    return Skeletonizer(
                      enabled: state.getMyCarsState == CubitState.loading,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "my_cars".tr(),
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          8.height,
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: 1.2,
                                ),
                            itemCount: state.cars?.length ?? 10,
                            itemBuilder: (context, index) => SelectCarCard(
                              car: state.cars?[index] ?? CarModel.dummy(),
                              onTap: (car) {
                                context.read<SelectCarCubit>().selectCar(
                                  car.id,
                                );
                              },
                              isSelected:
                                  context
                                      .read<SelectCarCubit>()
                                      .state
                                      .selectedCarId ==
                                  state.cars?[index].id,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
