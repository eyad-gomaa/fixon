import 'package:flutter/material.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/style_manager/text_style_manager.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    this.isLoading = false,
    this.onPressed,
    this.textStyle,
    this.width,
    this.height,
    this.isDisabled = false,
    this.backgroundColor,
    this.textColor,
  });
  final String text;
  final bool isLoading;
  final VoidCallback? onPressed;
  final TextStyle? textStyle;
  final double? width;
  final double? height;
  final bool? isDisabled;
  final Color? backgroundColor;
  final Color? textColor;
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: isDisabled ?? false,
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          constraints: BoxConstraints(maxHeight: height ?? double.infinity),
          padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color:
                backgroundColor ??
                (isDisabled ?? false
                    ? ColorManager.subText
                    : ColorManager.primary),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              isLoading
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(),
                    )
                  : Text(
                      text,
                      style:
                          textStyle ??
                          TextStyleManager.style18BoldWhite.copyWith(
                            color: textColor ?? Colors.white,
                          ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.text,
    this.isLoading = false,
    this.onPressed,
    this.textStyle,
    this.width,
    this.height,
  });
  final String text;
  final bool isLoading;
  final VoidCallback? onPressed;
  final TextStyle? textStyle;
  final double? width;
  final double? height;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: width ?? double.infinity,
          maxHeight: height ?? double.infinity,
        ),
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        decoration: BoxDecoration(
          color: ColorManager.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isLoading
                ? CircularProgressIndicator()
                : Text(
                    text,
                    style:
                        textStyle ??
                        TextStyleManager.style20BoldWhite.copyWith(
                          color: ColorManager.primary,
                        ),
                  ),
          ],
        ),
      ),
    );
  }
}
