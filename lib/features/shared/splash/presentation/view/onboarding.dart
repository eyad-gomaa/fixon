import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/shared/splash/presentation/view/widgets/onboarding_view_body.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          CustomImage(
            image: Assets.images.onBoardingBg.path,
            fit: BoxFit.cover,
          ),
          OnboardingViewBody(),
        ],
      ),
    );
  }
}
