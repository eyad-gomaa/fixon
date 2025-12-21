import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/constants/keys.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/features/shared/splash/presentation/view/widgets/onboarding_screen.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class OnboardingViewBody extends StatefulWidget {
  const OnboardingViewBody({super.key});

  @override
  State<OnboardingViewBody> createState() => _OnboardingViewBodyState();
}

class _OnboardingViewBodyState extends State<OnboardingViewBody> {
  int currentIndex = 0;
  final PageController pageController = PageController();
  void start() {
    getIt<SharedPrefsHelper>().setString(Keys.showOnboarding, "false");
    context.pushNamedAndRemoveUntil(
      RouterPath.userTypeView,
      predicate: (_) => false,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Stack(
          children: [_buildOnboardingBody(context), _buildAppBar(context)],
        ),
      ),
    );
  }

  Widget _buildOnboardingBody(BuildContext context) {
    return Column(
      children: [
        // PageView
        Expanded(
          child: PageView.builder(
            physics: NeverScrollableScrollPhysics(),
            controller: pageController,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            itemCount: _onboardingModels(context).length,
            itemBuilder: (context, index) => OnboardingScreen(
              onboardingModel: _onboardingModels(context)[index],
              index: index,
            ),
          ),
        ),
        44.height,
        // PageIndicator
        _buildPageIndicator(context),
        SizedBox(height: (context.height * 0.05)),

        // PrimaryButton
        PrimaryButton(
          text: currentIndex == _onboardingModels(context).length - 1
              ? "letsStart".tr()
              : "next".tr(),
          width: context.width * 0.6,
          onPressed: () {
            if (currentIndex == _onboardingModels(context).length - 1) {
              start();
            } else {
              pageController.nextPage(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            }
          },
        ),
        SizedBox(height: (context.height * 0.05)),
      ],
    );
  }

  SafeArea _buildAppBar(BuildContext context) {
    return SafeArea(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Skip Button
          if (currentIndex != _onboardingModels(context).length - 1) ...[
            TextButton(
              onPressed: () {
                start();
              },
              child: Text(
                "skip",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Spacer(),
          ],
          // Previous Button
          if (currentIndex != 0) ...[
            IconButton(
              onPressed: () {
                pageController.previousPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
              icon: Icon(Icons.arrow_forward_ios),
            ),
          ],
        ],
      ),
    );
  }

  Row _buildPageIndicator(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...List.generate(
          _onboardingModels(context).length,
          (index) => AnimatedContainer(
            duration: Duration(milliseconds: 300),
            width: index == currentIndex ? 30 : 20,
            height: 10,
            margin: EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              color: index == currentIndex
                  ? ColorManager.primary
                  : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }

  List<OnboardingModel> _onboardingModels(BuildContext context) => [
    OnboardingModel(
      title: "onboardingTitle1",
      description: "onboardingDescription1",
      image: Assets.images.onboardingImage1.path,
    ),
    OnboardingModel(
      title: "onboardingTitle2",
      description: "onboardingDescription2",
      image: Assets.images.onboardingImage2.path,
    ),
    OnboardingModel(
      title: "onboardingTitle3",
      description: "onboardingDescription3",
      image: Assets.images.onboardingImage3.path,
    ),
  ];
}

class OnboardingModel {
  final String title;
  final String description;
  final String image;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.image,
  });
}
