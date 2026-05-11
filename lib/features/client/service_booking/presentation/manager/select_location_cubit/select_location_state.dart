import 'package:latlong2/latlong.dart';

enum LocationStatus {
  initial,
  loadingCurrentLocation,
  loadingAddress,
  ready,
  error,
}

class SelectLocationState {
  final LatLng selectedLocation;
  final String address;
  final LocationStatus status;
  final String? errorMessage;

  const SelectLocationState({
    required this.selectedLocation,
    this.address = '',
    this.status = LocationStatus.initial,
    this.errorMessage,
  });

  // الموقع الافتراضي: جدة
  static const LatLng _defaultLocation = LatLng(21.5433, 39.1728);

  factory SelectLocationState.initial() => const SelectLocationState(
    selectedLocation: _defaultLocation,
    address: '',
    status: LocationStatus.initial,
  );

  bool get isLoadingCurrentLocation =>
      status == LocationStatus.loadingCurrentLocation;
  bool get isLoadingAddress => status == LocationStatus.loadingAddress;
  bool get canConfirm => address.isNotEmpty && status == LocationStatus.ready;

  SelectLocationState copyWith({
    LatLng? selectedLocation,
    String? address,
    LocationStatus? status,
    String? errorMessage,
  }) {
    return SelectLocationState(
      selectedLocation: selectedLocation ?? this.selectedLocation,
      address: address ?? this.address,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
