import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/constants/keys.dart' as app_keys;
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class UserTypeViewBody extends StatefulWidget {
  const UserTypeViewBody({super.key});

  @override
  State<UserTypeViewBody> createState() => _UserTypeViewBodyState();
}

class _UserTypeViewBodyState extends State<UserTypeViewBody> {
  UserType userType = UserType.customer;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomImage(
                    image: Assets.images.logoPng.path,
                    height: context.height * 0.1,
                    fit: BoxFit.scaleDown,
                  ),
                  24.height,
                  GestureDetector(
                    onTap: () {
                      context.locale == Locale('en')
                          ? context.setLocale(Locale('ar'))
                          : context.setLocale(Locale('en'));
                    },
                    child: Text(
                      "choose_your_interface".tr(),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  12.height,
                  Text(
                    "choose_your_interface_desc".tr(),
                    style: ThemeManager.getSubTextTheme(context),
                    textAlign: TextAlign.center,
                  ).paddingHorizontal(15),
                  SizedBox(height: (context.height * 0.05)),
                  Row(
                    children: [
                      _buildTypeCard(
                        context,
                        Assets.images.technician.path,
                        UserType.technician,
                      ),
                      20.width,
                      _buildTypeCard(
                        context,
                        Assets.images.user.path,
                        UserType.customer,
                      ),
                    ],
                  ),
                  24.height,
                ],
              ),
            ),
            PrimaryButton(
              onPressed: () {
                final storedUserType = userType == UserType.technician
                    ? app_keys.UserType.technician.name
                    : app_keys.UserType.client.name;
                getIt<SharedPrefsHelper>().setString(
                  app_keys.Keys.userType,
                  storedUserType,
                );
                context.pushNamed(RouterPath.signInView);
              },
              text: "next".tr(),
            ),
            SizedBox(height: (context.height * 0.05)),
          ],
        ),
      ),
    );
  }

  Expanded _buildTypeCard(
    BuildContext context,
    String image,
    UserType userType,
  ) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          setState(() {
            this.userType = userType;
          });
        },
        child: Container(
          padding: EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: ColorManager.white,
            border: this.userType == userType
                ? BoxBorder.fromLTRB(
                    top: BorderSide(
                      color: ColorManager.primary,
                      width: 2,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    bottom: BorderSide(
                      color: ColorManager.primary,
                      width: 10,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    left: BorderSide(
                      color: ColorManager.primary,
                      width: 2,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    right: BorderSide(
                      color: ColorManager.primary,
                      width: 2,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                  )
                : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomImage(
                image: image,
                height: context.height * 0.1,
                fit: BoxFit.scaleDown,
              ),
              12.height,
              Text(
                userType.name,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum UserType { technician, customer }

extension UserTypeExtension on UserType {
  String get name {
    switch (this) {
      case UserType.technician:
        return "technician".tr();
      case UserType.customer:
        return "customer".tr();
    }
  }
}
