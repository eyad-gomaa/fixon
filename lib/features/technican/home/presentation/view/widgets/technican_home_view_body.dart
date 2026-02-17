import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/technican/component/presentation/technican_service_card.dart';
import 'package:fixon/features/technican/history/data/models/tech_history_model.dart';
import 'package:fixon/features/technican/home/presentation/manager/cubit/teck_home_cubit.dart';
import 'package:fixon/features/technican/home/presentation/manager/cubit/teck_home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TechnicanHomeViewBody extends StatelessWidget {
  const TechnicanHomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.height,
        Text(
          "current_requests".tr(),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        12.height,
        Expanded(
          child: BlocBuilder<TeckHomeCubit, TeckHomeState>(
            buildWhen: (previous, current) =>
                previous.getCurrentRequestsStatus !=
                current.getCurrentRequestsStatus,
            builder: (context, state) {
              if (state.getCurrentRequestsStatus == CubitState.error) {
                return Center(child: Text(state.message ?? ""));
              }
              return Skeletonizer(
                enabled: state.getCurrentRequestsStatus == CubitState.loading,
                child: RefreshIndicator(
                  onRefresh: () async {
                    context.read<TeckHomeCubit>().getCurrentRequests();
                  },
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemBuilder: (context, index) => TechnicanServiceCard(
                      history:
                          state.getCurrentRequestsStatus == CubitState.loading
                          ? TechHistoryModel.dummy()
                          : state.currentRequests?[index] ??
                                TechHistoryModel.dummy(),
                    ),
                    itemCount:
                        state.getCurrentRequestsStatus == CubitState.loading
                        ? 10
                        : state.currentRequests?.length ?? 10,
                    separatorBuilder: (context, index) => 10.height,
                  ),
                ),
              );
            },
          ),
        ),
        90.height,
      ],
    ).paddingHorizontal(16);
  }
}
