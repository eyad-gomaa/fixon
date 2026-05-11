import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/base_image_picker.dart';
import 'package:fixon/features/client/chatbot/presentation/view/chatbot_view.dart';
import 'package:fixon/features/client/cars/presentation/manager/cars_cubit/cars_cubit.dart';
import 'package:fixon/features/client/cars/presentation/view/add_new_car.dart';
import 'package:fixon/features/client/cars/presentation/view/car_details_view.dart';
import 'package:fixon/features/client/cars/presentation/view/my_cars_view.dart';
import 'package:fixon/features/client/cars/presentation/view/technical_condition.dart';
import 'package:fixon/features/client/home/data/models/service_model.dart';
import 'package:fixon/features/client/home/presentation/view/client_bottom_nav_bar.dart';
import 'package:fixon/features/client/service_booking/data/models/service_booking_model.dart';
import 'package:fixon/features/client/service_booking/presentation/view/booking_confirmed_view.dart';
import 'package:fixon/features/client/service_booking/presentation/view/preview_service_payment.dart';
import 'package:fixon/features/client/service_booking/presentation/view/select_car_view.dart';
import 'package:fixon/features/client/service_booking/presentation/view/select_service_details_view.dart';
import 'package:fixon/features/client/service_booking/presentation/view/service_view.dart';
import 'package:fixon/features/client/service_history/presentation/view/history_details_view.dart';
import 'package:fixon/features/shared/auth/data/models/otp_view_arguments.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';
import 'package:fixon/features/shared/auth/presentation/manager/social_login.dart/social_login_cubit.dart';
import 'package:fixon/features/shared/auth/presentation/view/add_phone_view.dart';
import 'package:fixon/features/shared/auth/presentation/view/forget_password/assign_password_view.dart';
import 'package:fixon/features/shared/auth/presentation/view/otp/otp_view.dart';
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
import 'package:fixon/features/technican/home/presentation/view/technican_bottom_nav_bar.dart';
import 'package:fixon/features/technican/technican_service/presentation/view/add_service_condition.dart';
import 'package:fixon/features/technican/technican_service/presentation/view/technican_service_view.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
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
      case RouterPath.oOtpView:
        return _routeBuilder(
          OtpView(arguments: arguments as OtpViewArguments),
          routeName: RouterPath.oOtpView,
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
          CarDetailsView(carId: arguments),
          routeName: RouterPath.carDetailsView,
        );
      case RouterPath.technicalConditionView:
        return _routeBuilder(
          TechnicalConditionView(id: arguments as int),
          routeName: RouterPath.technicalConditionView,
        );
      case RouterPath.addNewCarView:
        return _routeBuilder(
          AddNewCarView(carsCubit: arguments as CarsCubit),
          routeName: RouterPath.addNewCarView,
        );
      case RouterPath.imagePreviewView:
        return _routeBuilder(
          ImagePreview(paths: arguments, onDelete: (paths) {}),
          routeName: RouterPath.imagePreviewView,
        );
      case RouterPath.profileView:
        return _routeBuilder(
          ProfileView(userData: arguments as AuthUser),
          routeName: RouterPath.profileView,
        );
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
      case RouterPath.technicanBottomNavBar:
        return _routeBuilder(
          TechnicanBottomNavBar(),
          routeName: RouterPath.technicanBottomNavBar,
        );
      case RouterPath.technicanServiceView:
        return _routeBuilder(
          TechnicanServiceView(id: arguments as int),
          routeName: RouterPath.technicanServiceView,
        );
      case RouterPath.addServiceConditionView:
        return _routeBuilder(
          AddServiceConditionView(serviceId: arguments as int),
          routeName: RouterPath.addServiceConditionView,
        );
      case RouterPath.serviceView:
        return _routeBuilder(
          ServiceView(service: arguments as ServiceModel),
          routeName: RouterPath.serviceView,
        );
      case RouterPath.selectCarView:
        return _routeBuilder(
          SelectCarView(serviceBooking: arguments as ServiceBookingModel),
          routeName: RouterPath.selectCarView,
        );
      case RouterPath.selectServiceDetailsView:
        return _routeBuilder(
          SelectServiceDetailsView(
            serviceBooking: arguments as ServiceBookingModel,
          ),
          routeName: RouterPath.selectServiceDetailsView,
        );
      case RouterPath.previewServicePaymentView:
        return _routeBuilder(
          PreviewServicePayment(
            serviceBooking: arguments as ServiceBookingModel,
          ),
          routeName: RouterPath.previewServicePaymentView,
        );
      case RouterPath.historyDetailsView:
        return _routeBuilder(
          HistoryDetailsView(id: arguments as int),
          routeName: RouterPath.historyDetailsView,
        );
      case RouterPath.bookingConfirmedView:
        final args = arguments as Map<String, dynamic>;
        return _routeBuilder(
          BookingConfirmedView(
            id: args['id'] as int,
            isPastBooking: args['isPastBooking'] as bool? ?? false,
          ),
          routeName: RouterPath.bookingConfirmedView,
        );
      case RouterPath.addPhoneView:
        return _routeBuilder(
          AddPhoneView(socialLoginCubit: arguments as SocialLoginCubit),
          routeName: RouterPath.addPhoneView,
        );
      case RouterPath.chatbotView:
        return _routeBuilder(
          const ChatbotView(),
          routeName: RouterPath.chatbotView,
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
