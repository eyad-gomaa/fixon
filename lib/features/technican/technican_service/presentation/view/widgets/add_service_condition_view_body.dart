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
    extends State<AddServiceConditionViewBody>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  int _currentPage = 0;
  List<Widget> _pages = [];

  /// itemId -> selected optionId (one option per item; editing overwrites)
  final Map<int, int> _selectedOptionsByItemId = {};
  final TextEditingController _mileageController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _pageController.addListener(() {
      if (_pageController.page != null) {
        setState(() {
          _currentPage = _pageController.page!.round();
        });
      }
    });
  }

  @override
  void dispose() {
    _mileageController.dispose();
    _notesController.dispose();
    _pageController.dispose();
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
      },
      builder: (context, state) {
        _pages = state.structure?.map((e) => _buildPage(e)).toList() ?? [];
        _pages.add(_buildLastPage());
        return Skeletonizer(
          enabled: state.getStructureStatus == CubitState.loading,
          child: Column(
            children: [
              if (state.getStructureStatus == CubitState.success) ...[
                LinearProgressIndicator(
                  value: (_currentPage + 1) / _pages.length,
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
                  itemCount: _pages.length,
                  itemBuilder: (context, index) => _pages[index],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNavigationButtons(
    BuildContext context,
    AddServiceConditionState state,
  ) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: _currentPage > 0
                  ? () {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  : null,
              child: Text(
                "previous".tr(),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: _currentPage > 0
                      ? ColorManager.subText
                      : ColorManager.subText.withValues(alpha: 0.5),
                ),
              ),
            ),
            if (state.getStructureStatus == CubitState.success) ...[
              if (_currentPage < _pages.length - 1) ...[
                GestureDetector(
                  onTap: (state.submitStatus == CubitState.loading)
                      ? null
                      : () {
                          if (_currentPage < _pages.length - 1) {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                  child: Row(
                    children: [
                      Text(
                        "next".tr(),
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: _currentPage < _pages.length - 1
                                  ? ColorManager.primary
                                  : ColorManager.primary.withValues(alpha: 0.5),
                            ),
                      ),
                      8.width,
                      Icon(
                        TablerIcons.chevron_left,
                        color: _currentPage < _pages.length - 1
                            ? ColorManager.primary
                            : ColorManager.primary.withValues(alpha: 0.5),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                PrimaryButton(
                  width: 48,
                  text: "save".tr(),
                  onPressed: () {
                    _submit();
                  },
                ),
              ],
            ],
          ],
        ),
      ),
    ).paddingHorizontal(16);
  }

  Widget _buildPage(ServiceConditionCategory category) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),

      child: Column(
        children: [
          20.height,
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ColorManager.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: Offset(0, 0),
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
                ...List.generate(category.items.length, (index) {
                  final serviceItem = category.items[index];
                  return CustomDropDown(
                    hint: serviceItem.name,
                    label: serviceItem.name,
                    value: _getSelectedOptionName(
                      serviceItem.options,
                      serviceItem.id,
                    ).toString(),
                    items: serviceItem.options
                        .map(
                          (e) => CustomDropDownItem(
                            title: e.value,
                            value: e.id.toString(),
                          ),
                        )
                        .toList(),
                    onChanged: (item) {
                      final optionId = int.tryParse(item.value);
                      if (optionId != null) {
                        setState(() {
                          _selectedOptionsByItemId[serviceItem.id] = optionId;
                        });
                      }
                    },
                  );
                }),
              ],
            ),
          ),
          40.height,
          _buildNavigationButtons(
            context,
            context.read<AddServiceConditionCubit>().state,
          ),
        ],
      ),
    );
  }

  String _getSelectedOptionName(
    List<ServiceConditionOption> options,
    int itemId,
  ) {
    final option = _selectedOptionsByItemId[itemId];
    if (option == null) return "";
    return options.firstWhere((e) => e.id == option).value;
  }

  Widget _buildLastPage() {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          20.height,

          Container(
            margin: EdgeInsets.symmetric(horizontal: 16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ColorManager.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: Offset(0, 0),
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
                  suffixIcon: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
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
            margin: EdgeInsets.symmetric(horizontal: 16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ColorManager.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: Offset(0, 0),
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
                  maxLines: 5,
                ),
              ],
            ),
          ),
          40.height,
          _buildNavigationButtons(
            context,
            context.read<AddServiceConditionCubit>().state,
          ),
        ],
      ),
    );
  }

  void _submit() {
    final mileage = int.tryParse(_mileageController.text.trim()) ?? 0;
    final notes = _notesController.text.trim();
    final optionIds = _selectedOptionsByItemId.values.toList();

    context.read<AddServiceConditionCubit>().submitCarCondition(
      serviceBookingId: widget.serviceId,
      mileage: mileage,
      notes: notes,
      optionIds: optionIds,
    );
  }
}
