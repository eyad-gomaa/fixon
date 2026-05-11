import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/select_location_cubit/select_location_cubit.dart';
import 'package:fixon/features/client/service_booking/presentation/manager/select_location_cubit/select_location_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';

class SelectLocationViewBody extends StatefulWidget {
  const SelectLocationViewBody({super.key});

  @override
  State<SelectLocationViewBody> createState() => _SelectLocationViewBodyState();
}

class _SelectLocationViewBodyState extends State<SelectLocationViewBody> {
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    context.read<SelectLocationCubit>().getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SelectLocationCubit, SelectLocationState>(
      listenWhen: (prev, curr) =>
          curr.status == LocationStatus.error ||
          (prev.status == LocationStatus.loadingCurrentLocation &&
              curr.status != LocationStatus.loadingCurrentLocation),
      listener: (context, state) {
        if (state.status != LocationStatus.loadingCurrentLocation &&
            state.status != LocationStatus.error) {
          _mapController.move(state.selectedLocation, 15);
        }

        if (state.status == LocationStatus.error &&
            state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!.tr()),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: state.selectedLocation,
                initialZoom: 15,
                onTap: (tapPosition, latLng) =>
                    context.read<SelectLocationCubit>().onMapTap(latLng),
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.all,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.fixon',
                  maxZoom: 19,
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: state.selectedLocation,
                      width: 50,
                      height: 50,
                      child: Icon(
                        Icons.location_on,
                        color: ColorManager.primary,
                        size: 50,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            Positioned(
              top: 16,
              right: 16,
              child: FloatingActionButton(
                heroTag: 'current_location',
                mini: true,
                backgroundColor: Colors.white,
                onPressed: state.isLoadingCurrentLocation
                    ? null
                    : () => context
                          .read<SelectLocationCubit>()
                          .getCurrentLocation(),
                child: state.isLoadingCurrentLocation
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(Icons.my_location, color: ColorManager.primary),
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(20),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: ColorManager.primary,
                          size: 22,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'selected_location'.tr(),
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: state.isLoadingAddress
                          ? Row(
                              children: [
                                const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  'loading_address'.tr(),
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            )
                          : Text(
                              state.address.isNotEmpty
                                  ? state.address
                                  : 'tap_to_select_location'.tr(),
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                    ),
                    const SizedBox(height: 16),

                    // زر التأكيد
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: state.canConfirm
                            ? () => Navigator.pop(
                                context,
                                context
                                    .read<SelectLocationCubit>()
                                    .locationResult,
                              )
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorManager.primary,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: ColorManager.primary
                              .withAlpha(100),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'confirm_location'.tr(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
