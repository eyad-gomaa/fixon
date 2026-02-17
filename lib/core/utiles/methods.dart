import 'package:dio/dio.dart';

class Methods {
  static String formatNumber(String countryCode, String phone) {
    if (countryCode == '+20') {
      if (phone.startsWith("0")) {
        return "$countryCode${phone.substring(1)}";
      }
    }
    return "$countryCode$phone";
  }

  static Future<FormData> toFormData(
    Map<String, dynamic> map,
    List<Map<String, List<String>>> files,
  ) async {
    final formData = FormData.fromMap(map);

    for (var fileEntry in files) {
      if (fileEntry.isEmpty) continue;

      final key = fileEntry.keys.first;
      final paths = fileEntry.values.first;

      if (paths.isEmpty) continue;

      try {
        final multipartFiles = await Future.wait(
          paths.map((path) => MultipartFile.fromFile(path)),
        );
        for (int index = 0; index < multipartFiles.length; index++) {
          formData.files.add(MapEntry("$key[$index]", multipartFiles[index]));
        }
      } catch (e) {
        rethrow;
      }
    }

    return formData;
  }

  static String removeCountryCode( String phone) {
    // Remove only if the country code is not '+20'
    if ( phone.startsWith('+20')) {
      phone = phone.substring('+20'.length);
      if (!phone.startsWith('0')) {
        phone = '0$phone';
      }
    }
    return phone;
  }
}
