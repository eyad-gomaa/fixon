import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/style_manager/text_style_manager.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/cars/presentation/view/my_cars_view.dart';
import 'package:fixon/features/client/service_history/presentation/view/my_history_view.dart';
import 'package:fixon/features/client/home/data/repos/home_repo.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_cubit.dart';
import 'package:fixon/features/client/home/presentation/view/client_home.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/client_home_view_body.dart';
import 'package:fixon/features/shared/settings/presentation/view/views/settings_view.dart';
import 'package:fixon/features/technican/history/presentation/view/technican_history_view.dart';
import 'package:fixon/features/technican/home/presentation/view/technican_home_view.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class TechnicanBottomNavBar extends StatefulWidget {
  const TechnicanBottomNavBar({super.key});

  @override
  State<TechnicanBottomNavBar> createState() => _TechnicanBottomNavBarState();
}

class _TechnicanBottomNavBarState extends State<TechnicanBottomNavBar> {
  final PageController _pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(homeRepo: getIt<HomeRepo>()),
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (context, index) => [
                  TechnicanHomeView(),
                  TechnicanHistoryView(),
                  SettingsView(),
                ][index],
              ),
            ),
            BottomNavBar(
              items: [
                BottomNavBarItem(
                  icon: Assets.icons.icHome.path,
                  title: "home".tr(),
                ),

                BottomNavBarItem(
                  icon: Assets.icons.icForm.path,
                  title: "history".tr(),
                ),
                BottomNavBarItem(
                  icon: Assets.icons.icSettings.path,
                  title: "settings".tr(),
                ),
              ],
              onTap: (index) {
                _pageController.jumpToPage(index);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key, required this.items, required this.onTap});
  final List<BottomNavBarItem> items;
  final Function(int) onTap;
  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar>
    with TickerProviderStateMixin {
  int _currentIndex = 0;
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
      begin: const Offset(0, 1.0), // Start from below the screen
      end: Offset.zero, // End at normal position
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
                  setState(() {
                    _currentIndex = index;
                  });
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
                        color: _currentIndex == index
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
                      widget.items[index].title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: _currentIndex == index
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
