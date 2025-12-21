import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/fix_on_app.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServices();
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('ar'),
      useOnlyLangCode: true,
      child: const FixOnApp(),
    ),
  );
}

Future<void> initServices() async {
  await EasyLocalization.ensureInitialized();
  // Disable Easy Localization debug logs
  EasyLocalization.logger.enableBuildModes = [];
  await setupServiceLocator();
}
