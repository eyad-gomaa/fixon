import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/shared/splash/presentation/view/widgets/onboarding_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({
    super.key,
    required this.onboardingModel,
    required this.index,
  });
  final int index;
  final OnboardingModel onboardingModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Spacer(),
        SizedBox(
          height: context.height * 0.25,
          child: CustomImage(image: onboardingModel.image, fit: BoxFit.contain),
        ),
        24.height,
        Expanded(
          child:
              Column(
                    children: [
                      Text(
                        onboardingModel.title,
                        style: Theme.of(
                          context,
                        ).textTheme.headlineMedium?.copyWith(fontSize: 20),
                        textAlign: TextAlign.center,
                      ),
                      24.height,
                      Text(
                        onboardingModel.description,
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Colors.black.withValues(alpha: 0.4),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                  .paddingSymmetric(horizontal: 40)
                  .animate()
                  .fade(duration: .5.seconds),
        ),
      ],
    );
  }
}
