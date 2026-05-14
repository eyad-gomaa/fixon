import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/home/data/models/banners.dart';
import 'package:fixon/features/client/home/data/models/car_model.dart';
import 'package:fixon/features/client/home/data/models/service_model.dart';
import 'package:fixon/features/shared/auth/data/models/sign_in_model.dart';

class HomeState {
  // get banners
  CubitState? getBannersStatus;
  List<BannerModel>? banners;
  // get Services
  CubitState? getServicesStatus;
  List<ServiceModel>? services;
  // get my cars
  CubitState? getMyCarsStatus;
  List<CarModel>? cars;
  // get user data
  CubitState? getUserDataStatus;
  AuthUser? userData;
  String? message;
  // need update kilometer counter
  CubitState? needUpdateKilometerCounterStatus;
  bool? needUpdateKilometerCounter;
  // bottom nav index
  int? currentBottomNavIndex;

  HomeState({
    this.getBannersStatus = CubitState.initial,
    this.banners = const [],
    this.getServicesStatus = CubitState.initial,
    this.services = const [],
    this.getMyCarsStatus = CubitState.initial,
    this.cars = const [],
    this.getUserDataStatus = CubitState.initial,
    this.userData,
    this.message,
    this.needUpdateKilometerCounterStatus = CubitState.initial,
    this.needUpdateKilometerCounter,
    this.currentBottomNavIndex = 0,
  });
  HomeState copyWith({
    // get banners
    CubitState? getBannersStatus,
    List<BannerModel>? banners,
    // get services
    CubitState? getServicesStatus,
    List<ServiceModel>? services,
    // get my cars
    CubitState? getMyCarsStatus,
    List<CarModel>? cars,
    // get user data
    CubitState? getUserDataStatus,
    AuthUser? userData,
    String? message,
    // need update kilometer counter
    CubitState? needUpdateKilometerCounterStatus,
    bool? needUpdateKilometerCounter,
    // bottom nav index
    int? currentBottomNavIndex,
  }) {
    return HomeState(
      // get banners
      getBannersStatus: getBannersStatus ?? this.getBannersStatus,
      banners: banners ?? this.banners,
      // get services
      getServicesStatus: getServicesStatus ?? this.getServicesStatus,
      services: services ?? this.services,
      // get my cars
      getMyCarsStatus: getMyCarsStatus ?? this.getMyCarsStatus,
      cars: cars ?? this.cars,
      // get user data
      getUserDataStatus: getUserDataStatus ?? this.getUserDataStatus,
      userData: userData ?? this.userData,
      message: message ?? this.message,
      // need update kilometer counter
      needUpdateKilometerCounterStatus:
          needUpdateKilometerCounterStatus ??
          this.needUpdateKilometerCounterStatus,
      needUpdateKilometerCounter:
          needUpdateKilometerCounter ?? this.needUpdateKilometerCounter,
      // bottom nav index
      currentBottomNavIndex:
          currentBottomNavIndex ?? this.currentBottomNavIndex,
    );
  }
}
