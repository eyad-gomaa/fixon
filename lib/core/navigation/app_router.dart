import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/base_image_picker.dart';
import 'package:fixon/features/client/cars/presentation/view/add_new_car.dart';
import 'package:fixon/features/client/cars/presentation/view/car_details_view.dart';
import 'package:fixon/features/client/cars/presentation/view/my_cars_view.dart';
import 'package:fixon/features/client/cars/presentation/view/technical_condition.dart';
import 'package:fixon/features/client/home/presentation/view/client_bottom_nav_bar.dart';
import 'package:fixon/features/shared/auth/presentation/view/forget_password/assign_password_view.dart';
import 'package:fixon/features/shared/auth/presentation/view/forget_password/forget_password_otp_view.dart';
import 'package:fixon/features/shared/auth/presentation/view/forget_password/forget_password_view.dart';
import 'package:fixon/features/shared/auth/presentation/view/sign_in/sign_in_view.dart';
import 'package:fixon/features/shared/auth/presentation/view/sign_up/sign_up_view.dart';
import 'package:fixon/features/shared/auth/presentation/view/user_type_view.dart';
import 'package:fixon/features/shared/change_password/presentation/view/change_password_view.dart';
import 'package:fixon/features/shared/contact_us/presentation/view/contact_us_view.dart';
import 'package:fixon/features/shared/notifications/presentation/view/notifications_view.dart';
import 'package:fixon/features/shared/settings/presentation/view/views/change_language_view.dart';
import 'package:fixon/features/shared/settings/presentation/view/views/profile_view.dart';
import 'package:fixon/features/shared/splash/presentation/view/onboarding.dart';
import 'package:fixon/features/shared/splash/presentation/view/splash_view.dart';
import 'package:flutter/material.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    final arguments = settings.arguments as dynamic;
    switch (settings.name) {
      case RouterPath.splashView:
        return _routeBuilder(SplashView(), routeName: RouterPath.splashView);
      case RouterPath.onboardingView:
        return _routeBuilder(
          OnboardingView(),
          routeName: RouterPath.onboardingView,
        );
      case RouterPath.userTypeView:
        return _routeBuilder(
          UserTypeView(),
          routeName: RouterPath.userTypeView,
        );
      case RouterPath.signInView:
        return _routeBuilder(SignInView(), routeName: RouterPath.signInView);
      case RouterPath.signUpView:
        return _routeBuilder(SignUpView(), routeName: RouterPath.signUpView);
      case RouterPath.forgetPasswordView:
        return _routeBuilder(
          ForgetPasswordView(),
          routeName: RouterPath.forgetPasswordView,
        );
      case RouterPath.forgetPasswordOtpView:
        return _routeBuilder(
          ForgetPasswordOtpView(),
          routeName: RouterPath.forgetPasswordOtpView,
        );
      case RouterPath.assignPasswordView:
        return _routeBuilder(
          AssignPasswordView(),
          routeName: RouterPath.assignPasswordView,
        );
      case RouterPath.clientBottomNavBar:
        return _routeBuilder(
          ClientBottomNavBar(),
          routeName: RouterPath.clientBottomNavBar,
        );
      case RouterPath.myCarsView:
        return _routeBuilder(MyCarsView(), routeName: RouterPath.myCarsView);
      case RouterPath.changeLanguageView:
        return _routeBuilder(
          ChangeLanguageView(),
          routeName: RouterPath.changeLanguageView,
        );
      case RouterPath.carDetailsView:
        return _routeBuilder(
          CarDetailsView(),
          routeName: RouterPath.carDetailsView,
        );
      case RouterPath.technicalConditionView:
        return _routeBuilder(
          TechnicalConditionView(),
          routeName: RouterPath.technicalConditionView,
        );
      case RouterPath.addNewCarView:
        return _routeBuilder(
          AddNewCarView(),
          routeName: RouterPath.addNewCarView,
        );
      case RouterPath.imagePreviewView:
        return _routeBuilder(
          ImagePreview(paths: arguments, onDelete: (paths) {}),
          routeName: RouterPath.imagePreviewView,
        );
      case RouterPath.profileView:
        return _routeBuilder(ProfileView(), routeName: RouterPath.profileView);
      case RouterPath.notificationsView:
        return _routeBuilder(
          NotificationsView(),
          routeName: RouterPath.notificationsView,
        );
      case RouterPath.changePasswordView:
        return _routeBuilder(
          ChangePasswordView(),
          routeName: RouterPath.changePasswordView,
        );
      case RouterPath.contactUsView:
        return _routeBuilder(
          ContactUsView(),
          routeName: RouterPath.contactUsView,
        );
      default:
        return null;
    }
  }

  Route _routeBuilder(Widget page, {required String routeName}) {
    return MaterialPageRoute(
      builder: (context) => page,
      settings: RouteSettings(name: routeName),
    );
  }
}
