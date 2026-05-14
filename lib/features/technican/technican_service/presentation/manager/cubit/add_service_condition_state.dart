import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/technican/technican_service/data/models/service_condition_structure_model.dart';

class AddServiceConditionState {
  final CubitState? getStructureStatus;
  final List<ServiceConditionCategory>? structure;
  final String? errorMessage;
  final CubitState? submitStatus;

  // Page navigation
  final int currentPage;
  final int totalPages;

  // Form data
  final Map<int, int> selectedOptionsByItemId;
  final String mileage;
  final String notes;

  AddServiceConditionState({
    this.getStructureStatus = CubitState.initial,
    this.structure,
    this.errorMessage,
    this.submitStatus = CubitState.initial,
    this.currentPage = 0,
    this.totalPages = 0,
    this.selectedOptionsByItemId = const {},
    this.mileage = '',
    this.notes = '',
  });

  AddServiceConditionState copyWith({
    CubitState? getStructureStatus,
    List<ServiceConditionCategory>? structure,
    String? errorMessage,
    CubitState? submitStatus,
    int? currentPage,
    int? totalPages,
    Map<int, int>? selectedOptionsByItemId,
    String? mileage,
    String? notes,
  }) {
    return AddServiceConditionState(
      getStructureStatus: getStructureStatus ?? this.getStructureStatus,
      structure: structure ?? this.structure,
      errorMessage: errorMessage ?? this.errorMessage,
      submitStatus: submitStatus ?? this.submitStatus,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      selectedOptionsByItemId:
          selectedOptionsByItemId ?? this.selectedOptionsByItemId,
      mileage: mileage ?? this.mileage,
      notes: notes ?? this.notes,
    );
  }

  bool get isLastPage => currentPage == totalPages - 1;

  bool get canGoNext {
    if (totalPages == 0) return false;

    // آخر صفحة: تحقق من الكيلومترات فقط
    if (isLastPage) {
      return mileage.trim().isNotEmpty;
    }

    // صفحات الـ categories: تحقق من كل الـ items
    if (currentPage < (structure?.length ?? 0)) {
      final category = structure![currentPage];
      for (var item in category.items) {
        if (!selectedOptionsByItemId.containsKey(item.id)) {
          return false;
        }
      }
      return true;
    }

    return false;
  }
}
