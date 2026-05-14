import 'dart:convert';
import 'package:fixon/core/constants/keys.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/local_storage_manager/secure_storage_helper.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/utiles/app_logger.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';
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
    super.initState();
    Future.delayed(3.seconds, () async {
      if (!mounted) return;

      final token = await getIt<SecureStorageHelper>().getString(Keys.token);
      final userData = getIt<SharedPrefsHelper>().getString(Keys.userData);

      AppLogger.log("token: $token");
      AppLogger.log("userData: $userData");

      if (token != null &&
          token.isNotEmpty &&
          userData != null &&
          userData.isNotEmpty) {
        try {
          final authUser = AuthUser.fromJson(jsonDecode(userData));
          AppLogger.log("authUser: ${authUser.type}");

          if (!mounted) return;

          if (authUser.type == UserType.client) {
            context.pushNamedAndRemoveUntil(
              RouterPath.clientBottomNavBar,
              predicate: (_) => false,
            );
            return;
          } else if (authUser.type == UserType.technician) {
            context.pushNamedAndRemoveUntil(
              RouterPath.technicanBottomNavBar,
              predicate: (_) => false,
            );
            return;
          }
        } catch (e) {
          AppLogger.log("Error parsing user data: $e");
          // Clear invalid data
          await getIt<SecureStorageHelper>().remove(Keys.token);
          getIt<SharedPrefsHelper>().remove(Keys.userData);
        }
      }

      // No valid session, go to onboarding or user type
      if (!mounted) return;

      final showOnboarding =
          getIt<SharedPrefsHelper>().getBool(Keys.showOnboarding) ?? true;
      if (showOnboarding) {
        context.pushNamedAndRemoveUntil(
          RouterPath.onboardingView,
          predicate: (_) => false,
        );
      } else {
        context.pushNamedAndRemoveUntil(
          RouterPath.userTypeView,
          predicate: (_) => false,
        );
      }
    });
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
