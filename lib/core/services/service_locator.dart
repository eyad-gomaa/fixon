import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:fixon/core/local_storage_manager/secure_storage_helper.dart';
import 'package:fixon/core/networking/api_constants.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

void updateDioLanguage(String lang) {
  final dio = getIt<Dio>();
  dio.options.headers['lang'] = lang;
}

Future<void> setupServiceLocator() async {
  // =============================== Secure Storage ===============================
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => FlutterSecureStorage(),
  );
  getIt.registerLazySingleton<SecureStorageHelper>(
    () => SecureStorageHelper(secureStorage: getIt<FlutterSecureStorage>()),
  );
  // =============================== Shared Preferences ===============================
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  getIt.registerLazySingleton<SharedPrefsHelper>(
    () => SharedPrefsHelper(sharedPreferences: getIt<SharedPreferences>()),
  );
  final token = await getIt<SecureStorageHelper>().getToken();
  final baseUrl = ApiConstants.baseUrl;

  final Dio dio = Dio(
    BaseOptions(
      maxRedirects: 10000,
      connectTimeout: Duration(seconds: 300),
      baseUrl: baseUrl,
      headers: {
        'Accept': 'application/json',
        'lang': Platform.localeName.split('_').last == 'ar' ? 'ar' : 'en',
        'Content-Type': 'application/json',
        if (token != null)
          'Authorization': "Bearer $token"
        else
          'Authorization':
              "Bearer 28|d8WEXVVqwDlN8itPvgqVXEJqoBamhBUebMhEQJsO88fbbfab",
      },
    ),
  );

  dio.interceptors.add(
    PrettyDioLogger(
      responseBody: true,
      error: true,
      requestHeader: true,
      request: true,
      compact: true,
      maxWidth: 90,
      requestBody: true,
      responseHeader: true,
      logPrint: (object) {
        log(object.toString());
      },
    ),
  );

  getIt.registerLazySingleton<Dio>(() {
    return dio;
  });

  getIt.registerLazySingleton<ApiService>(() {
    return ApiService(getIt<Dio>());
  });
}
