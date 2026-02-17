import 'package:country_code_picker_plus/country_code_picker_plus.dart';
import 'package:easy_localization/easy_localization.dart'
    show StringTranslateExtension;
import 'package:flutter/material.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.controller,
    this.isPassword,
    this.validator,
    this.onChanged,
    this.onTapOutside,
    this.countryCodeController,
    this.labelWidget,
    this.maxLines,
  });
  final String? label;
  final String? hint;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final bool? isPassword;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onTapOutside;
  final TextEditingController? countryCodeController;
  final Widget? labelWidget;
  final int? maxLines;
  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool showContent;
  @override
  void initState() {
    super.initState();
    widget.countryCodeController?.text = '+20';
    showContent = widget.isPassword ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(widget.label!, style: Theme.of(context).textTheme.titleMedium!),
          SizedBox(height: 10),
        ],
        Row(
          children: [
            Expanded(
              child: TextFormField(
                keyboardType: widget.keyboardType,
                decoration: _buildInputDecoration(context, widget.hint),
                controller: widget.controller,
                obscureText: showContent,
                validator: widget.validator,
                onChanged: widget.onChanged,
                maxLines: (showContent ? 1 : (widget.maxLines ?? 1)),
                onTapOutside: (event) {
                  FocusScope.of(context).unfocus();
                  widget.onTapOutside?.call();
                },
              ),
            ),
            if (widget.keyboardType == TextInputType.phone) ...[
              8.width,
              _buildCountryCodePicker(context),
            ],
          ],
        ),
      ],
    );
  }

  InputDecoration _buildInputDecoration(BuildContext context, String? hint) {
    return InputDecoration(
      hintText: hint,
      border: _buildInputBorder(),
      enabledBorder: _buildInputBorder(),
      focusedBorder: _buildInputBorder(),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedErrorBorder: _buildInputBorder(),
      disabledBorder: _buildInputBorder(),
      filled: true,
      fillColor: ColorManager.white,
      hintStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
        fontWeight: FontWeight.bold,
        color: ColorManager.subText,
      ),
      prefixIcon: widget.prefixIcon,
      suffixIcon: _buildSuffixIcon(),
      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    );
  }

  OutlineInputBorder _buildInputBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: ColorManager.border),
      borderRadius: BorderRadius.circular(8),
    );
  }

  Container _buildCountryCodePicker(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: CountryCodePicker(
        padding: EdgeInsets.zero,
        mode: CountryCodePickerMode.dialog,
        onChanged: (country) {
          widget.countryCodeController?.text = country.dialCode;
        },
        initialSelection: 'EG',
        showFlag: true,
        showDropDownButton: false,
        flagDecoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
        searchDecoration: _buildInputDecoration(context, "country".tr()),

        boxDecoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
        builder: (country) {
          return Row(
            children: [
              Icon(
                TablerIcons.chevron_down,
                color: ColorManager.subText,
                size: 24,
              ),
              4.width,
              Text(
                country?.dialCode ?? '',
                style: Theme.of(context).textTheme.titleMedium,
                textDirection: TextDirection.rtl,
              ),
              4.width,
              if (country != null)
                Container(
                  margin: const EdgeInsets.only(right: 8.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Image.asset(
                    country.flagUri,
                    package: 'country_code_picker_plus',
                    width: 30,
                    height: 24,
                    fit: BoxFit.cover,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.isPassword ?? false) {
      return IconButton(
        onPressed: () {
          setState(() {
            showContent = !showContent;
          });
        },
        icon: showContent
            ? Icon(Icons.visibility, color: Colors.grey.shade400)
            : Icon(Icons.visibility_off, color: Colors.grey.shade400),
      );
    }
    return widget.suffixIcon;
  }
}
