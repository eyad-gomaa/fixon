import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/car_card.dart';
import 'package:fixon/features/client/home/data/models/car_model.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyCarsSection extends StatelessWidget {
  const MyCarsSection({super.key, required this.cars});
  final List<CarModel> cars;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("my_cars".tr(), style: Theme.of(context).textTheme.titleLarge),
            GestureDetector(
              onTap: () {
                context.read<HomeCubit>().changeBottomNavIndex(1);
              },
              child: Text(
                "show_more".tr(),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: ThemeManager.getSubTextTheme(context).color,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
        16.height,
        IntrinsicHeight(
          child: Row(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: cars
                .map((e) => Expanded(child: CarCard(car: e)))
                .toList(),
          ),
        ),
      ],
    );
  }
}
