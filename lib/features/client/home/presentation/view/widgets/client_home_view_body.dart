import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/banners.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/core/widgets/painters/dotted_border_painter.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_cubit.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_state.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/available_services_section.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/my_cars_section.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/reminders_section.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ClientHomeViewBody extends StatelessWidget {
  const ClientHomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.getBannersStatus != current.getBannersStatus ||
          previous.getServicesStatus != current.getServicesStatus ||
          previous.getMyCarsStatus != current.getMyCarsStatus ||
          previous.getUserDataStatus != current.getUserDataStatus,
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            context.read<HomeCubit>().getUserData();
            context.read<HomeCubit>().getBanners();
            context.read<HomeCubit>().getServices();
            context.read<HomeCubit>().getMyCars();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Skeletonizer(
                  enabled: state.getBannersStatus == CubitState.loading,
                  child: Banners(
                    banners:
                        state.banners?.map((e) => e.image ?? '').toList() ?? [],
                  ),
                ),
                16.height,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (state.needUpdateKilometerCounter == true) ...[
                        RemindersSection(),
                        16.height,
                      ],
                      AvailableServicesSection(),
                      16.height,
                      if (state.getMyCarsStatus == CubitState.success &&
                          (state.cars?.isNotEmpty ?? false)) ...[
                        Skeletonizer(
                          enabled: state.getMyCarsStatus == CubitState.loading,
                          child: MyCarsSection(cars: state.cars ?? []),
                        ),
                      ],
                    ],
                  ),
                ),
                150.height,
              ],
            ),
          ),
        );
      },
    );
  }
}
