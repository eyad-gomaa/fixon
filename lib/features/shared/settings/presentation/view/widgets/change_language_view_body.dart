import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/card_decoration.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class ChangeLanguageViewBody extends StatefulWidget {
  const ChangeLanguageViewBody({super.key});

  @override
  State<ChangeLanguageViewBody> createState() => _ChangeLanguageViewBodyState();
}

class _ChangeLanguageViewBodyState extends State<ChangeLanguageViewBody> {
  List<_LanguageItem> languages = [
    _LanguageItem(
      name: "English",
      image: Assets.icons.english.path,
      locale: Locale('en'),
    ),
    _LanguageItem(
      name: "Arabic",
      image: Assets.icons.arabic.path,
      locale: Locale('ar'),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: List.generate(
          languages.length,
          (index) => CardDecoration(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            child: RadioListTile(
              value: languages[index].locale,
              groupValue: context.locale,
              onChanged: (value) {
                context.setLocale(languages[index].locale);
                getIt<ApiService>().updateLocale(context: context);
              },
              secondary: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    languages[index].name,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  8.width,
                  CustomImage(
                    image: languages[index].image,
                    height: 24,
                    fit: BoxFit.scaleDown,
                  ),
                ],
              ),
            ),
          ).paddingOnly(bottom: 12),
        ),
      ),
    );
  }
}

class _LanguageItem {
  final String name;
  final String image;
  final Locale locale;

  _LanguageItem({
    required this.name,
    required this.image,
    required this.locale,
  });
}
