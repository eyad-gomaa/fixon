import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:flutter/material.dart';

class FakeField extends StatelessWidget {
  const FakeField({
    super.key,
    this.hint,
    this.label,
    this.isDropdown = false,
    this.prefixIcon,
  });
  final String? hint;
  final String? label;
  final bool isDropdown;
  final Widget? prefixIcon;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: Theme.of(context).textTheme.titleMedium),
          8.height,
        ],
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              if (prefixIcon != null) prefixIcon!,
              8.width,
              Text(
                hint ?? "",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ColorManager.subText,
                ),
              ),
              if (isDropdown) ...[
                Spacer(),
                Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 16,
                  color: ColorManager.secondaryText,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
