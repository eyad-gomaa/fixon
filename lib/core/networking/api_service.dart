import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fixon/core/local_storage_manager/secure_storage_helper.dart';
import 'package:fixon/core/networking/api_constants.dart';
import 'package:fixon/core/networking/errors/server_failure.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/utiles/app_logger.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class ApiService {
  final Dio _dio;
  bool _isInitialized = false;

  ApiService(this._dio) {
    _initLogger();
  }

  // =================== Initialize Dio =================
  Future<void> initHeaders() async {
    final String? token = await getIt<SecureStorageHelper>().getToken();
    final baseUrl = ApiConstants.baseUrl;
    _dio.options = BaseOptions(
      baseUrl: baseUrl,
      headers: {
        'Accept-Language': 'ar',
        if (token != null) 'Authorization': "Bearer $token",
        "Accept": "application/json",
      },
    );
    _isInitialized = true;
  }

  Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await initHeaders();
    }
  }

  void _initLogger() {
    _dio.interceptors.add(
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
  }

  // =================== Update Headers =================
  Future<void> updateHeaders({BuildContext? context}) async {
    final String? token = await getIt<SecureStorageHelper>().getToken();
    _dio.options.headers['Authorization'] = "Bearer $token";
  }

  Future<void> updateLocale({BuildContext? context}) async {
    _dio.options.headers['Accept-Language'] = Localizations.localeOf(
      context!,
    ).languageCode;
  }

  // =================== Request =================
  Future<dynamic> request<T>({
    required String endPoint,
    dynamic data,
    required RequestMethod method,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    T Function(dynamic json)? transform,
  }) async {
    await _ensureInitialized();
    try {
      final filteredData = _filterNullValues(data);
      final response = await _dio.request(
        endPoint,
        data: filteredData,
        options: Options(method: method.name.toUpperCase(), headers: headers),
        queryParameters: queryParameters,
      );
      if (transform != null) {
        return transform(response.data);
      }
      return response.data;
    } on DioException catch (e) {
      AppLogger.logError(e.toString());
      throw ServerFailure.fromDioError(dioException: e).errMessage;
    } catch (e) {
      AppLogger.logError(e.toString());
      rethrow;
    }
  }

  // =================== Upload Data =================
  Future<Map<String, dynamic>> uploadFormData({
    required String endPoint,
    required FormData formData,
  }) async {
    await _ensureInitialized();
    final response = await _dio.post(
      endPoint,
      data: formData,
      options: Options(headers: {'Content-Type': 'multipart/form-data'}),
    );
    return response.data;
  }

  Future<Map<String, dynamic>> uploadFile({
    required String endPoint,
    required Map<String, dynamic> data,
    required Map<String, dynamic> files,
  }) async {
    var formData = FormData.fromMap(data);

    for (var entry in files.entries) {
      if (entry.value is List<String>) {
        for (var path in entry.value) {
          if (path.isNotEmpty) {
            formData.files.add(
              MapEntry(entry.key, await MultipartFile.fromFile(path)),
            );
          }
        }
      } else if (entry.value is String) {
        if (entry.value.isNotEmpty) {
          formData.files.add(
            MapEntry(entry.key, await MultipartFile.fromFile(entry.value)),
          );
        }
      }
    }

    var response = await _dio.put(endPoint, data: formData);
    return response.data;
  }

  Future<Map<String, dynamic>> downloadFile({
    required String endPoint,
    required String savePath,
  }) async {
    var response = await _dio.download(endPoint, savePath);
    return response.data;
  }

  Future<Map<String, dynamic>> downloadFileWithProgress({
    required String endPoint,
    required String savePath,
  }) async {
    var response = await _dio.download(endPoint, savePath);
    return response.data;
  }

  // =================== Filter Null Values =================
  dynamic _filterNullValues(dynamic body) {
    if (body == null) return null;
    if (body is FormData) {
      // Filter out null or empty values from FormData fields
      final filteredFields = body.fields
          .where((entry) => entry.value.isNotEmpty)
          .toList();
      // Keep all files
      final filteredFormData = FormData.fromMap({});
      filteredFormData.fields.addAll(filteredFields);
      filteredFormData.files.addAll(body.files);
      return filteredFormData;
    }
    final filteredMap = Map<String, dynamic>.from(body);
    filteredMap.removeWhere((key, value) => value == null);
    return filteredMap;
  }
}

enum RequestMethod { get, post, put, delete, patch }
