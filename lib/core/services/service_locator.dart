import 'package:dio/dio.dart';
import 'package:fixon/core/local_storage_manager/secure_storage_helper.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/client/cars/data/repos/car_details_repo.dart';
import 'package:fixon/features/client/cars/data/repos/cars_repo.dart';
import 'package:fixon/features/client/cars/data/repos/technican_condition_repo.dart';
import 'package:fixon/features/client/service_history/data/repo/history_repo.dart';
import 'package:fixon/features/client/home/data/repos/home_repo.dart';
import 'package:fixon/features/client/service_booking/data/repos/booking_details_repo.dart';
import 'package:fixon/features/client/service_booking/data/repos/service_repo.dart';
import 'package:fixon/features/client/service_history/data/repo/service_details_repo.dart';
import 'package:fixon/features/shared/auth/data/repos/otp_repo.dart';
import 'package:fixon/features/shared/auth/data/repos/sign_in_repo.dart';
import 'package:fixon/features/shared/auth/data/repos/sign_up_repo.dart';
import 'package:fixon/features/client/chatbot/data/repos/chatbot_repo.dart';
import 'package:fixon/features/shared/auth/data/repos/social_auth_repo.dart';
import 'package:fixon/features/shared/change_password/data/settings_repo.dart';
import 'package:fixon/features/shared/notifications/data/repos/notifications_repo.dart';
import 'package:fixon/features/technican/history/data/tech_history_repo.dart';
import 'package:fixon/features/technican/home/data/repos/tech_home_repo.dart';
import 'package:fixon/features/technican/technican_service/data/repo/tech_service_repo.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  getIt.registerLazySingleton<Dio>(() {
    return Dio();
  });

  getIt.registerLazySingleton<ApiService>(() {
    return ApiService(getIt<Dio>());
  });
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => FlutterSecureStorage(),
  );
  getIt.registerLazySingleton<SecureStorageHelper>(
    () => SecureStorageHelper(secureStorage: getIt<FlutterSecureStorage>()),
  );
  getIt.registerSingletonAsync<SharedPreferences>(
    () => SharedPreferences.getInstance(),
  );
  getIt.registerLazySingleton<SharedPrefsHelper>(
    () => SharedPrefsHelper(sharedPreferences: getIt<SharedPreferences>()),
  );

  getIt.registerLazySingleton<SignInRepo>(() {
    return SignInRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<HomeRepo>(() {
    return HomeRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<HistoryRepo>(() {
    return HistoryRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<CarsRepo>(() {
    return CarsRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<CarDetailsRepo>(() {
    return CarDetailsRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<ServiceRepo>(() {
    return ServiceRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<BookingDetailsRepo>(() {
    return BookingDetailsRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<NotificationsRepo>(() {
    return NotificationsRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<SignUpRepo>(() {
    return SignUpRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<OtpRepo>(() {
    return OtpRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<SettingsRepo>(() {
    return SettingsRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<TechHistoryRepo>(() {
    return TechHistoryRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<TechHomeRepo>(() {
    return TechHomeRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<TechServiceRepo>(() {
    return TechServiceRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<TechnicanConditionRepo>(() {
    return TechnicanConditionRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<ServiceDetailsRepo>(() {
    return ServiceDetailsRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<SocialAuthRepo>(() {
    return SocialAuthRepo(apiService: getIt<ApiService>());
  });
  getIt.registerLazySingleton<ChatbotRepo>(() {
    return ChatbotRepo(apiService: getIt<ApiService>());
  });
}
