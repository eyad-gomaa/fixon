import 'package:bloc/bloc.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/home/data/repos/home_repo.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_state.dart';
import 'package:flutter/material.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.homeRepo}) : super(HomeState()) {
    getUserData();
    getBanners();
    needUpdateKilometerCounter();
    getServices();
    getMyCars();
  }
  final HomeRepo homeRepo;
  final PageController pageController = PageController();

  void changeBottomNavIndex(int index) {
    emit(state.copyWith(currentBottomNavIndex: index));
    pageController.jumpToPage(index);
  }

  Future<void> getUserData() async {
    emit(state.copyWith(getUserDataStatus: CubitState.loading));
    final response = await homeRepo.getUserData();
    response.fold(
      (l) =>
          emit(state.copyWith(getUserDataStatus: CubitState.error, message: l)),
      (r) => emit(
        state.copyWith(getUserDataStatus: CubitState.success, userData: r),
      ),
    );
  }

  Future<void> getBanners() async {
    emit(state.copyWith(getBannersStatus: CubitState.loading));
    final banners = await homeRepo.getBanners();
    banners.fold(
      (l) => emit(state.copyWith(getBannersStatus: CubitState.error)),
      (r) => emit(
        state.copyWith(getBannersStatus: CubitState.success, banners: r),
      ),
    );
  }

  Future<void> needUpdateKilometerCounter() async {
    emit(state.copyWith(needUpdateKilometerCounterStatus: CubitState.loading));
    final response = await homeRepo.needUpdateKilometerCounter();
    response.fold(
      (l) => emit(
        state.copyWith(
          needUpdateKilometerCounterStatus: CubitState.error,
          message: l,
        ),
      ),
      (r) => emit(
        state.copyWith(
          needUpdateKilometerCounterStatus: CubitState.success,
          needUpdateKilometerCounter: r,
        ),
      ),
    );
  }

  Future<void> getServices() async {
    emit(state.copyWith(getServicesStatus: CubitState.loading));
    final services = await homeRepo.getServices();
    services.fold(
      (l) => emit(state.copyWith(getServicesStatus: CubitState.error)),
      (r) => emit(
        state.copyWith(getServicesStatus: CubitState.success, services: r),
      ),
    );
  }

  Future<void> getMyCars() async {
    emit(state.copyWith(getMyCarsStatus: CubitState.loading));
    final cars = await homeRepo.getMyCars();
    cars.fold(
      (l) => emit(state.copyWith(getMyCarsStatus: CubitState.error)),
      (r) => emit(state.copyWith(getMyCarsStatus: CubitState.success, cars: r)),
    );
  }
}
