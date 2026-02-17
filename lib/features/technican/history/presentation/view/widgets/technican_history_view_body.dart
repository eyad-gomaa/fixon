import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/CustomEmptyListWidget.dart';
import 'package:fixon/core/widgets/custom_error_widget.dart';
import 'package:fixon/features/technican/component/presentation/technican_service_card.dart';
import 'package:fixon/features/technican/history/data/models/tech_history_model.dart';
import 'package:fixon/features/technican/history/presentation/manager/cubit/teck_history_cubit.dart';
import 'package:fixon/features/technican/history/presentation/manager/cubit/teck_history_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TechnicanHistoryViewBody extends StatefulWidget {
  const TechnicanHistoryViewBody({super.key});

  @override
  State<TechnicanHistoryViewBody> createState() =>
      _TechnicanHistoryViewBodyState();
}

class _TechnicanHistoryViewBodyState extends State<TechnicanHistoryViewBody>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    context.read<TeckHistoryCubit>().getTechHistory(status: "current");
    _tabController.addListener(() {
      if (_tabController.index == 0) {
        context.read<TeckHistoryCubit>().getTechHistory(status: "current");
      } else {
        context.read<TeckHistoryCubit>().getTechHistory(status: "history");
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.height,
        Stack(
          children: [
            TabBar(
              controller: _tabController,
              dividerColor: Colors.transparent,
              indicator: _RoundedUnderlineIndicator(
                borderSide: BorderSide(color: ColorManager.primary, width: 3),
                radius: 4,
              ),
              indicatorSize: TabBarIndicatorSize.label,
              labelStyle: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              unselectedLabelStyle: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400),
              tabs: [
                Tab(text: "current".tr()),
                Tab(text: "past".tr()),
              ],
            ),
            Positioned.fill(
              child: Align(
                alignment: Alignment.center,
                child: Container(
                  width: 1,
                  height: 30,
                  color: ColorManager.border,
                ),
              ),
            ),
          ],
        ),
        12.height,
        Expanded(child: _buildCurrentTab()),
        90.height,
      ],
    ).paddingHorizontal(16);
  }

  Widget _buildCurrentTab() {
    return BlocBuilder<TeckHistoryCubit, TeckHistoryState>(
      builder: (context, state) {
        if (state.getHistoryStatus == CubitState.error) {
          return CustomErrorWidget(
            onRetry: () {
              context.read<TeckHistoryCubit>().getTechHistory(
                status: _tabController.index == 0 ? "current" : "history",
              );
            },
            errorTitle: "error_loading_history".tr(),
            errorMessage: "error_loading_history_description".tr(),
          );
        }
        if (state.getHistoryStatus == CubitState.success &&
            (state.history.isEmpty)) {
          return CustomEmptyListWidget(
            emptyStateTitle: "no_history_found".tr(),
            emptyStateMessage: "no_history_found_description".tr(),
          );
        }
        return Skeletonizer(
          enabled: state.getHistoryStatus == CubitState.loading,
          child: RefreshIndicator(
            onRefresh: () async {
              context.read<TeckHistoryCubit>().getTechHistory(
                status: _tabController.index == 0 ? "current" : "history",
              );
            },
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              itemBuilder: (context, index) => TechnicanServiceCard(
                history: state.getHistoryStatus == CubitState.loading
                    ? TechHistoryModel.dummy()
                    : state.history[index],
              ),
              itemCount: state.getHistoryStatus == CubitState.loading
                  ? 10
                  : state.history.length,
              separatorBuilder: (context, index) => 10.height,
            ),
          ),
        );
      },
    );
  }


}

class _RoundedUnderlineIndicator extends Decoration {
  final BorderSide borderSide;
  final double radius;

  const _RoundedUnderlineIndicator({
    required this.borderSide,
    this.radius = 4.0,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _RoundedUnderlinePainter(borderSide: borderSide, radius: radius);
  }
}

class _RoundedUnderlinePainter extends BoxPainter {
  final BorderSide borderSide;
  final double radius;

  _RoundedUnderlinePainter({required this.borderSide, required this.radius});

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final Rect rect = offset & configuration.size!;
    final Paint paint = Paint()
      ..color = borderSide.color
      ..strokeWidth = borderSide.width
      ..style = PaintingStyle.fill;

    final double indicatorHeight = borderSide.width;
    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        rect.left,
        rect.bottom - indicatorHeight,
        rect.width,
        indicatorHeight,
      ),
      Radius.circular(radius),
    );

    canvas.drawRRect(rrect, paint);
  }
}
