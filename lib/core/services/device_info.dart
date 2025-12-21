import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfo {
  final DeviceInfoPlugin deviceInfo;

  DeviceInfo({required this.deviceInfo});
  Future<String> getDeviceId() async {
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo
          .id; // OR androidInfo.androidId (recommended for unique ID)
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor ?? "null"; // Unique ID for iOS
    } else {
      return "null";
    }
  }

  Future<String> getDeviceType() async {
    if (Platform.isAndroid) {
      return "android";
    } else if (Platform.isIOS) {
      return "ios";
    } else {
      return "null";
    }
  }
}
