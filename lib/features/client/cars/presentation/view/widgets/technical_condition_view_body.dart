import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/fields/custom_text_field.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class TechnicalConditionViewBody extends StatelessWidget {
  const TechnicalConditionViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: List.generate(
            3,
            (_) => _buildSection(context, "المحرك والأنظمة الكهربائية"),
          ),
        ),
      ),
    );
  }

  Container _buildSection(BuildContext context, String title) {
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
              CustomImage(
                image: Assets.images.logoPng.path,
                height: 24,
                width: 24,
              ),
              8.width,
              Text(title, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          21.height,
          Column(
            spacing: 8,
            children: List.generate(
              3,
              (_) => _buildSectionItem(context, "فلتر الزيت", "جيد"),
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
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Text(
                value,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
