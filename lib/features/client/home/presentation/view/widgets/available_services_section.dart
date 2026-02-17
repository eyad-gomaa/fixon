import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_cubit.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AvailableServicesSection extends StatelessWidget {
  const AvailableServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "available_services".tr(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            8.height,
            Skeletonizer(
              enabled: state.getServicesStatus == CubitState.loading,
              child: GridView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                children:
                    state.services
                        ?.map(
                          (e) => AvailableServiceCard(
                            image: e.icon ?? '',
                            title: e.name,
                            onTap: () {
                              context.pushNamed(RouterPath.serviceView, arguments: e);
                            },
                          ),
                        )
                        .toList() ??
                    [],
              ),
            ),
          ],
        );
      },
    );
  }

}

class AvailableServiceCard extends StatelessWidget {
  const AvailableServiceCard({
    super.key,
    required this.image,
    required this.title,
    required this.onTap,
  });

  final String image;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: ColorManager.subText.withAlpha(50)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImage(
              image: image,
              height: 40,
              width: 40,
              clipType: ClipType.circle,
            ),
            16.height,
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: ThemeManager.getSecondaryTextColor(context),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
