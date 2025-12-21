import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/technical_condition_view_body.dart';
import 'package:flutter/material.dart';

class TechnicalConditionView extends StatelessWidget {
  const TechnicalConditionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "الحالة الفنية"),
      body: TechnicalConditionViewBody(),
    );
  }
}
