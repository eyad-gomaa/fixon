import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/utiles/progress_helper.dart';
import 'package:fixon/core/utiles/toast_helper.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/fields/custom_drop_down.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/technican/technican_service/data/models/service_condition_structure_model.dart';
import 'package:fixon/features/technican/technican_service/presentation/manager/cubit/add_service_condition_cubit.dart';
import 'package:fixon/features/technican/technican_service/presentation/manager/cubit/add_service_condition_state.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AddServiceConditionViewBody extends StatefulWidget {
  const AddServiceConditionViewBody({super.key, required this.serviceId});
  final int serviceId;

  @override
  State<AddServiceConditionViewBody> createState() =>
      _AddServiceConditionViewBodyState();
}

class _AddServiceConditionViewBodyState
    extends State<AddServiceConditionViewBody> {
  late PageController _pageController;
  late TextEditingController _mileageController;
  late TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _mileageController = TextEditingController();
    _notesController = TextEditingController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _mileageController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddServiceConditionCubit, AddServiceConditionState>(
      listener: (context, state) {
        if (state.submitStatus == CubitState.success) {
          ProgressHelper.hide();
          Navigator.of(context).pop(true);
        } else if (state.submitStatus == CubitState.error) {
          ProgressHelper.hide();
          ToastHelper.showToast(state.errorMessage ?? "");
        } else if (state.submitStatus == CubitState.loading) {
          ProgressHelper.show();
        }

        // Sync page controller with state
        if (_pageController.hasClients &&
            _pageController.page?.round() != state.currentPage) {
          _pageController.jumpToPage(state.currentPage);
        }
      },
      builder: (context, state) {
        final pages = _buildPages(state);

        return Skeletonizer(
          enabled: state.getStructureStatus == CubitState.loading,
          child: Column(
            children: [
              if (state.getStructureStatus == CubitState.success &&
                  state.totalPages > 0) ...[
                LinearProgressIndicator(
                  value: (state.currentPage + 1) / state.totalPages,
                  color: ColorManager.primary,
                  backgroundColor: ColorManager.border,
                  borderRadius: BorderRadius.circular(16),
                  minHeight: 7,
                ).paddingHorizontal(16),
                16.height,
              ],
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: pages.length,
                  itemBuilder: (context, index) => pages[index],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildPages(AddServiceConditionState state) {
    final pages = <Widget>[];

    // Category pages
    if (state.structure != null) {
      for (var category in state.structure!) {
        pages.add(_buildCategoryPage(category, state));
      }
    }

    // Last page (mileage & notes)
    pages.add(_buildLastPage(state));

    return pages;
  }

  Widget _buildCategoryPage(
    ServiceConditionCategory category,
    AddServiceConditionState state,
  ) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          20.height,
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ColorManager.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 16,
              children: [
                Row(
                  children: [
                    CustomImage(image: category.icon, height: 24, width: 24),
                    8.width,
                    Text(
                      category.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                ...category.items.map(
                  (item) => _buildDropdownField(item, state),
                ),
              ],
            ),
          ),
          40.height,
          _buildNavigationButtons(state),
        ],
      ),
    );
  }

  Widget _buildDropdownField(
    ServiceConditionItem item,
    AddServiceConditionState state,
  ) {
    final selectedOptionId = state.selectedOptionsByItemId[item.id];
    final selectedOption = selectedOptionId != null
        ? item.options.firstWhere((e) => e.id == selectedOptionId).value
        : "";

    return CustomDropDown(
      hint: item.name,
      label: item.name,
      value: selectedOption,
      items: item.options
          .map(
            (e) => CustomDropDownItem(title: e.value, value: e.id.toString()),
          )
          .toList(),
      onChanged: (selectedItem) {
        final optionId = int.tryParse(selectedItem.value);
        if (optionId != null) {
          context.read<AddServiceConditionCubit>().selectOption(
            item.id,
            optionId,
          );
        }
      },
    );
  }

  Widget _buildLastPage(AddServiceConditionState state) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          20.height,
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ColorManager.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 16,
              children: [
                Row(
                  children: [
                    CustomImage(
                      image: Assets.icons.icLamb.path,
                      height: 24,
                      width: 24,
                    ),
                    8.width,
                    Text(
                      "update_kilometer_counter".tr(),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                CustomTextField(
                  hint: "12000",
                  label: "kilometer_counter".tr(),
                  keyboardType: TextInputType.number,
                  controller: _mileageController,
                  onChanged: (value) {
                    context.read<AddServiceConditionCubit>().updateMileage(
                      value,
                    );
                  },
                  suffixIcon: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          border: BoxBorder.fromLTRB(
                            right: BorderSide(color: ColorManager.border),
                          ),
                        ),
                        child: Text(
                          "km".tr(),
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(
                                fontWeight: FontWeight.bold,
                                color: ColorManager.secondaryText,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          16.height,
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ColorManager.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 16,
              children: [
                Row(
                  children: [
                    CustomImage(
                      image: Assets.icons.icLamb.path,
                      height: 24,
                      width: 24,
                    ),
                    8.width,
                    Text(
                      "extra_notes".tr(),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                CustomTextField(
                  hint: "write_extra_notes".tr(),
                  label: "extra_notes".tr(),
                  keyboardType: TextInputType.text,
                  controller: _notesController,
                  onChanged: (value) {
                    context.read<AddServiceConditionCubit>().updateNotes(value);
                  },
                  maxLines: 5,
                ),
              ],
            ),
          ),
          40.height,
          _buildNavigationButtons(state),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons(AddServiceConditionState state) {
    if (state.totalPages == 0) {
      return const SizedBox.shrink();
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // زر السابق
            GestureDetector(
              onTap: state.currentPage > 0
                  ? () =>
                        context.read<AddServiceConditionCubit>().previousPage()
                  : null,
              child: Text(
                "previous".tr(),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: state.currentPage > 0
                      ? ColorManager.subText
                      : ColorManager.subText.withValues(alpha: 0.5),
                ),
              ),
            ),

            // زر التالي أو حفظ
            if (state.isLastPage)
              PrimaryButton(
                width: 100,
                text: "save".tr(),
                onPressed:
                    state.canGoNext && state.submitStatus != CubitState.loading
                    ? () {
                        context
                            .read<AddServiceConditionCubit>()
                            .submitCarCondition(
                              serviceBookingId: widget.serviceId,
                            );
                      }
                    : null,
              )
            else
              GestureDetector(
                onTap:
                    state.canGoNext && state.submitStatus != CubitState.loading
                    ? () => context.read<AddServiceConditionCubit>().nextPage()
                    : null,
                child: Row(
                  children: [
                    Text(
                      "next".tr(),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: state.canGoNext
                            ? ColorManager.primary
                            : ColorManager.primary.withValues(alpha: 0.5),
                      ),
                    ),
                    8.width,
                    Icon(
                      TablerIcons.chevron_left,
                      color: state.canGoNext
                          ? ColorManager.primary
                          : ColorManager.primary.withValues(alpha: 0.5),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    ).paddingHorizontal(16);
  }
}
