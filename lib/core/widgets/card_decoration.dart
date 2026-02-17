import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:flutter/material.dart';

class CardDecoration extends StatelessWidget {
  const CardDecoration({
    super.key,
    required this.child,
    this.padding,
    this.borderColor,
  });
  final Widget child;
  final EdgeInsets? padding;
  final Color? borderColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor ?? ColorManager.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }
}
