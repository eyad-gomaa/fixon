import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/cars/presentation/view/my_cars_view.dart';
import 'package:fixon/features/client/service_history/presentation/view/my_history_view.dart';
import 'package:fixon/features/client/home/data/repos/home_repo.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_cubit.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_state.dart';
import 'package:fixon/features/client/home/presentation/view/client_home.dart';
import 'package:fixon/features/shared/settings/presentation/view/views/settings_view.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClientBottomNavBar extends StatefulWidget {
  const ClientBottomNavBar({super.key});

  @override
  State<ClientBottomNavBar> createState() => _ClientBottomNavBarState();
}

class _ClientBottomNavBarState extends State<ClientBottomNavBar> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(homeRepo: getIt<HomeRepo>()),
      child: Builder(
        builder: (context) {
          return Scaffold(
            body: Stack(
              children: [
                Positioned.fill(
                  child: PageView.builder(
                    controller: context.read<HomeCubit>().pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    itemBuilder: (context, index) => [
                      ClientHome(),
                      MyCarsView(),
                      MyHistoryView(),
                      SettingsView(),
                    ][index],
                  ),
                ),
                BottomNavBar(
                  items: [
                    BottomNavBarItem(
                      icon: Assets.icons.icHome.path,
                      title: "home",
                    ),
                    BottomNavBarItem(
                      icon: Assets.icons.icCar.path,
                      title: "my_cars",
                    ),
                    BottomNavBarItem(
                      icon: Assets.icons.icForm.path,
                      title: "history",
                    ),
                    BottomNavBarItem(
                      icon: Assets.icons.icSettings.path,
                      title: "settings",
                    ),
                  ],
                  onTap: (index) {
                    context.read<HomeCubit>().changeBottomNavIndex(index);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key, required this.items, required this.onTap});
  final List<BottomNavBarItem> items;
  final Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.currentBottomNavIndex != current.currentBottomNavIndex,
      builder: (context, state) {
        return _BottomNavBarContent(
          items: items,
          onTap: onTap,
          currentIndex: state.currentBottomNavIndex ?? 0,
        );
      },
    );
  }
}

class _BottomNavBarContent extends StatefulWidget {
  const _BottomNavBarContent({
    required this.items,
    required this.onTap,
    required this.currentIndex,
  });
  final List<BottomNavBarItem> items;
  final Function(int) onTap;
  final int currentIndex;

  @override
  State<_BottomNavBarContent> createState() => _BottomNavBarContentState();
}

class _BottomNavBarContentState extends State<_BottomNavBarContent>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.linear));

    // Start the animation
    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              widget.items.length,
              (index) => GestureDetector(
                onTap: () {
                  widget.onTap(index);
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: widget.currentIndex == index
                            ? ColorManager.primary
                            : null,
                        shape: BoxShape.circle,
                      ),
                      child: CustomImage(
                        image: widget.items[index].icon,
                        height: 24,
                        width: 24,
                      ),
                    ),
                    4.height,
                    Text(
                      widget.items[index].title.tr(),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: widget.currentIndex == index
                            ? ColorManager.white
                            : ColorManager.subText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class BottomNavBarItem {
  final String icon;
  final String title;

  BottomNavBarItem({required this.icon, required this.title});
}
