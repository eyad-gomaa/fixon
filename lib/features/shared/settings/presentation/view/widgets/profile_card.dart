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
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      // bloc: context.read<HomeCubit>()..getUserData(),
      builder: (context, state) {
        return Skeletonizer(
          enabled: state.getUserDataStatus == CubitState.loading,
          child: InkWell(
            onTap: () {
              context.pushNamed(
                RouterPath.profileView,
                arguments: state.userData,
              );
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(
                  color: ColorManager.subText.withValues(alpha: 0.3),
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomImage(
                        image: state.userData?.photo ?? "",
                        height: 40,
                        width: 40,
                        clipType: ClipType.circle,
                        fit: BoxFit.cover,
                      ),
                      12.width,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            state.userData?.name ?? "",
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          8.height,
                          Text(
                            "profile_details".tr(),
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(
                                  color: ThemeManager.getSecondaryTextColor(
                                    context,
                                  ),
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Icon(Icons.arrow_forward_ios),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
