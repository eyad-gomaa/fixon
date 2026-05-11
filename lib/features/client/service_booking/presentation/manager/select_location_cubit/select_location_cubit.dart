import 'package:fixon/features/client/service_booking/presentation/manager/select_location_cubit/select_location_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class SelectLocationCubit extends Cubit<SelectLocationState> {
  SelectLocationCubit() : super(SelectLocationState.initial());

  // الحصول على الموقع الحالي
  Future<void> getCurrentLocation() async {
    emit(state.copyWith(status: LocationStatus.loadingCurrentLocation));

    try {
      // التحقق من الصلاحيات
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          emit(
            state.copyWith(
              status: LocationStatus.error,
              errorMessage: 'location_permission_denied',
            ),
          );
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        emit(
          state.copyWith(
            status: LocationStatus.error,
            errorMessage: 'location_permission_denied_forever',
          ),
        );
        return;
      }

      // الحصول على الموقع
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      final newLocation = LatLng(position.latitude, position.longitude);

      emit(
        state.copyWith(
          selectedLocation: newLocation,
          status: LocationStatus.loadingAddress,
        ),
      );

      await _fetchAddress(newLocation);
    } catch (_) {
      emit(
        state.copyWith(
          status: LocationStatus.error,
          errorMessage: 'error_getting_location',
        ),
      );
    }
  }

  // تحديث الموقع عند الضغط على الخريطة
  Future<void> onMapTap(LatLng location) async {
    emit(
      state.copyWith(
        selectedLocation: location,
        status: LocationStatus.loadingAddress,
      ),
    );
    await _fetchAddress(location);
  }

  // جلب العنوان من الإحداثيات
  Future<void> _fetchAddress(LatLng location) async {
    try {
      final placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );

      if (placemarks.isNotEmpty) {
        final address = _formatAddress(placemarks.first);
        emit(state.copyWith(address: address, status: LocationStatus.ready));
      } else {
        emit(
          state.copyWith(
            address: 'unknown_location',
            status: LocationStatus.ready,
          ),
        );
      }
    } catch (_) {
      emit(
        state.copyWith(
          address: 'unknown_location',
          status: LocationStatus.ready,
        ),
      );
    }
  }

  String _formatAddress(Placemark place) {
    final parts = <String>[
      if (place.street != null && place.street!.isNotEmpty) place.street!,
      if (place.subLocality != null && place.subLocality!.isNotEmpty)
        place.subLocality!,
      if (place.locality != null && place.locality!.isNotEmpty) place.locality!,
      if (place.country != null && place.country!.isNotEmpty) place.country!,
    ];
    return parts.isNotEmpty ? parts.join(', ') : 'unknown_location';
  }

  // بيانات الموقع المحدد للإرجاع
  Map<String, dynamic> get locationResult => {
    'lat': state.selectedLocation.latitude,
    'lng': state.selectedLocation.longitude,
    'locationName': state.address,
  };
}
