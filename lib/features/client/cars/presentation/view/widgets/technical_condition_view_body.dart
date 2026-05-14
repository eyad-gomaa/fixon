import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/widgets/CustomEmptyListWidget.dart';
import 'package:fixon/core/widgets/custom_error_widget.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/cars/data/models/technican_condition_model.dart';
import 'package:fixon/features/client/cars/presentation/manager/technican_condition_cubit/technican_condition_cubit.dart';
import 'package:fixon/features/client/cars/presentation/manager/technican_condition_cubit/technican_condition_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TechnicalConditionViewBody extends StatelessWidget {
  const TechnicalConditionViewBody({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TechnicanConditionCubit, TechnicanConditionState>(
      builder: (context, state) {
        if (state.getTechnicanConditionStatus == CubitState.error) {
          return CustomErrorWidget(
            onRetry: () {
              context.read<TechnicanConditionCubit>().getTechnicanCondition(id);
            },
            errorTitle: "error_loading_technican_condition".tr(),
            errorMessage: "error_loading_technican_condition_description".tr(),
          );
        }
        if (state.getTechnicanConditionStatus == CubitState.success &&
            state.technicanCondition.isEmpty) {
          return CustomEmptyListWidget(
            emptyStateTitle: "no_technican_condition_found".tr(),
            emptyStateMessage: "no_technican_condition_found_description".tr(),
          );
        }
        return Skeletonizer(
          enabled: state.getTechnicanConditionStatus == CubitState.loading,
          child: RefreshIndicator(
            onRefresh: () async {
              context.read<TechnicanConditionCubit>().getTechnicanCondition(id);
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                spacing: 10,
                children: [
                  ...List.generate(
                    state.getTechnicanConditionStatus == CubitState.loading
                        ? 10
                        : state.technicanCondition.length,
                    (index) => _buildSection(
                      context,
                      state.getTechnicanConditionStatus == CubitState.loading
                          ? null
                          : state.technicanCondition[index],
                    ),
                  ),
                  if ((state.notes ?? '').trim().isNotEmpty)
                    _buildNotesSection(context, state.notes ?? ''),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Container _buildSection(
    BuildContext context,
    TechnicanConditionCategoryModel? category,
  ) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorManager.white,

        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomImage(image: category?.icon ?? "", height: 24, width: 24),
              8.width,
              Text(
                category?.name ?? "",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          21.height,
          Column(
            spacing: 8,
            children: List.generate(
              category?.items?.length ?? 0,
              (index) => _buildSectionItem(
                context,
                category?.items?[index].name ?? "",
                category?.items?[index].selectedOption?.value ?? "",
              ),
            ),
          ),
        ],
      ),
    );
  }

  Column _buildSectionItem(BuildContext context, String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        8.height,
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w400),
          ),
        ),
      ],
    );
  }

  Container _buildNotesSection(BuildContext context, String notes) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "extra_notes".tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          12.height,
          Text(
            notes,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
