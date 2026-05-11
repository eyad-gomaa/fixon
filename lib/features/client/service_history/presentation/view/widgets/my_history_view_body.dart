import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/CustomEmptyListWidget.dart';
import 'package:fixon/core/widgets/custom_error_widget.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/car_service_history_card.dart';
import 'package:fixon/features/client/service_history/data/models/history_model.dart';
import 'package:fixon/features/client/service_history/presentation/manager/service_history_cubit/history_cubit.dart';
import 'package:fixon/features/client/service_history/presentation/manager/service_history_cubit/history_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MyHistoryViewBody extends StatefulWidget {
  const MyHistoryViewBody({super.key});

  @override
  State<MyHistoryViewBody> createState() => _MyHistoryViewBodyState();
}

class _MyHistoryViewBodyState extends State<MyHistoryViewBody>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;
      if (_tabController.index == 0) {
        context.read<HistoryCubit>().getHistory(status: "current");
      } else {
        context.read<HistoryCubit>().getHistory(status: "past");
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HistoryCubit, HistoryState>(
      buildWhen: (previous, current) =>
          previous.getHistoryStatus != current.getHistoryStatus,
      builder: (context, state) {
        if (state.getHistoryStatus == CubitState.error) {
          return CustomErrorWidget(
            onRetry: () {
              context.read<HistoryCubit>().getHistory(
                status: _tabController.index == 0 ? "current" : "past",
              );
            },
            errorTitle: "error_loading_history".tr(),
            errorMessage: "error_loading_history_description".tr(),
          );
        }
        if (state.getHistoryStatus == CubitState.success &&
            (state.history?.isEmpty ?? true)) {
          return Column(
            children: [
              TabBar(
                indicatorColor: ColorManager.primary,
                controller: _tabController,
                labelColor: ColorManager.primary,
                labelStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                padding: EdgeInsets.zero,
                indicatorSize: TabBarIndicatorSize.label,
                indicatorWeight: 3,
                dividerHeight: 0,

                tabs: [
                  Tab(text: "current".tr()),
                  Tab(text: "past".tr()),
                ],
              ),
              Expanded(
                child: CustomEmptyListWidget(
                  emptyStateTitle: "no_history_found".tr(),
                  emptyStateMessage: "no_history_found_description".tr(),
                ),
              ),
            ],
          ).paddingHorizontal(16);
        }
        return Column(
          children: [
            TabBar(
              controller: _tabController,
              indicatorColor: ColorManager.primary,
              labelColor: ColorManager.primary,
              unselectedLabelColor: ColorManager.subText,
              indicatorSize: TabBarIndicatorSize.label,
              indicatorWeight: 3,
              dividerHeight: 0,
              tabs: [
                Tab(text: "current".tr()),
                Tab(text: "past".tr()),
              ],
            ),
            12.height,
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  context.read<HistoryCubit>().getHistory(
                    status: _tabController.index == 0 ? "current" : "past",
                  );
                },
                child: Skeletonizer(
                  enabled: state.getHistoryStatus == CubitState.loading,
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: state.getHistoryStatus == CubitState.loading
                        ? 10
                        : state.history?.length ?? 10,
                    itemBuilder: (context, index) => CarServiseHistoryCard(
                      history: state.getHistoryStatus == CubitState.loading
                          ? HistoryModel.dummy()
                          : state.history?[index] ?? HistoryModel.dummy(),
                      isPastBooking: _tabController.index == 1,
                    ),
                    separatorBuilder: (context, index) => 10.height,
                  ),
                ),
              ),
            ),
            SizedBox(height: 100),
          ],
        ).paddingHorizontal(16);
      },
    );
  }
}
