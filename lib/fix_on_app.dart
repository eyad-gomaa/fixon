import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/app_router.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/features/shared/splash/presentation/view/splash_view.dart';
import 'package:flutter/material.dart';

class FixOnApp extends StatelessWidget {
  const FixOnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: AppRouter.navigatorKey,
      debugShowCheckedModeBanner: false,
      initialRoute: RouterPath.splashView,
      onGenerateRoute: AppRouter().generateRoute,
      home: SplashView(),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: ThemeManager.lightTheme,
    );
  }
}