import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/icon_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_cubit.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_state.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ClientHomeAppbar extends StatelessWidget {
  const ClientHomeAppbar({super.key, required this.userData});
  final AuthUser? userData;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Skeletonizer(
              enabled: state.getUserDataStatus == CubitState.loading,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomImage(
                        image: userData?.photo ?? "",
                        height: 38,
                        width: 38,
                        clipType: ClipType.circle,
                        fit: BoxFit.cover,
                      ),
                      8.width,
                      Column(
                        children: [
                          Text(
                            "welcome_fixon".tr(),
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          4.height,
                          Row(
                            children: [
                              Icon(TablerIcons.map_pin, color: Colors.black54),
                              3.width,
                              Text(
                                "saudi_jeddah".tr(),
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black54,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  // IconButton(
                  //   color: ColorManager.primary,
                  //   padding: EdgeInsets.all(8),
                  //   style: IconButton.styleFrom(
                  //     backgroundColor: ColorManager.primary.withValues(
                  //       alpha: 0.1,
                  //     ),
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(10),
                  //     ),
                  //   ),
                  //   onPressed: () {},
                  //   icon: Icon(TablerIcons.message_chatbot),
                  // ),
                  IconButton(
                    color: ColorManager.primary,
                    padding: const EdgeInsets.all(8),
                    style: IconButton.styleFrom(
                      backgroundColor: ColorManager.primary.withValues(
                        alpha: 0.1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pushNamed(RouterPath.chatbotView);
                    },
                    icon: CustomImage(
                      image: IconManager.chatBot,
                      width: 22,
                      height: 22,
                      fit: BoxFit.contain,
                    ),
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
