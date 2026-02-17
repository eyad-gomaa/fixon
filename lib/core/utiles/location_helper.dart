import 'package:easy_localization/easy_localization.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:fixon/core/utiles/app_logger.dart';

class LocationHelper {
  static Future<Position>? getCurrentLocation() async {
    try {
      if (!await checkPermission()) {
        throw Exception('Location permission denied');
      }
      return await Geolocator.getCurrentPosition();
    } on Exception catch (e) {
      AppLogger.logError('Error getting current location', e);
      throw Exception('Error getting current location');
    }
  }

  static Future<void> requestPermission() async {
    try {
      await Geolocator.requestPermission();
    } on Exception catch (e) {
      AppLogger.logError('Error requesting location permission', e);
      throw Exception('Error requesting location permission');
    }
  }

  static Future<bool> checkPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      await requestPermission();
    }
    return await Geolocator.checkPermission() ==
            LocationPermission.whileInUse ||
        await Geolocator.checkPermission() == LocationPermission.always;
  }

  static Future<void> openAppSettings() async {
    await Geolocator.openAppSettings();
  }

  static Future<String> getAddressFromLatLng(
    double latitude,
    double longitude,
  ) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );
      Placemark place = placemarks.first;
      return "${place.name}, ${place.street}, ${place.locality}, ${place.country}";
    } on Exception catch (e) {
      AppLogger.logError('Error getting address from lat lng', e);
      throw Exception('Error getting address from lat lng');
    }
  }

  static Future<List<Map<String, dynamic>>> searchLocation(String query) async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://nominatim.openstreetmap.org/search?format=json&q=$query&limit=5&addressdetails=1',
        ),
        headers: {'User-Agent': 'MehnaApp/1.0'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data
            .map(
              (item) => {
                'display_name': item['display_name'],
                'lat': double.parse(item['lat']),
                'lng': double.parse(item['lon']),
              },
            )
            .toList();
      } else {
        throw Exception('errorSearchingLocation'.tr());
      }
    } on Exception catch (e) {
      AppLogger.logError('Error searching location', e);
      throw Exception('errorSearchingLocation'.tr());
    }
  }
}
