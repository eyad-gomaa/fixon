import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    Future.delayed(3.seconds, () {
      context.pushNamedAndRemoveUntil(RouterPath.onboardingView, predicate: (_) => false);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomImage(
        image: Assets.images.logoPng.path,
        height: context.responsiveHeight(121),
      ).animate().moveX(duration: 300.ms, begin: context.height),
    );
  }
}
