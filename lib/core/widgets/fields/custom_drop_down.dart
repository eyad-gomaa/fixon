import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/base_image_picker.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    super.key,
    required this.items,
    this.hint,
    this.label,
    required this.onChanged,
  });
  final List<CustomDropDownItem> items;
  final String? hint;
  final String? label;
  final Function(CustomDropDownItem) onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: Theme.of(context).textTheme.titleMedium),
          10.height,
        ],
        ExpansionTile(
          minTileHeight: 0,
          tilePadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: ColorManager.border),
          ),
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: ColorManager.border),
          ),
          title: Text(
            hint ?? "",
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              fontWeight: FontWeight.bold,
              color: ColorManager.subText,
            ),
          ),

          children: [
            Container(
              constraints: BoxConstraints(maxHeight: context.height * 0.3),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Divider(color: ColorManager.border, height: 0.5),
                    ...items
                        .map(
                          (item) => ListTile(
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 8,
                            ),
                            minLeadingWidth: 0,
                            minTileHeight: 0,
                            visualDensity: VisualDensity.compact,
                            dense: true,
                            tileColor: ColorManager.white,
                            titleAlignment: ListTileTitleAlignment.center,
                            title: Text(item.title),
                            onTap: () => onChanged(item),
                            shape: Border(
                              bottom: BorderSide(
                                color: ColorManager.border,
                                width: 0.5,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ],
                ),
              ),
            ),
          ],
        ),
        // DropdownButtonFormField(
        //   hint: Text(
        //     hint ?? "",
        //     style: Theme.of(context).textTheme.bodySmall!.copyWith(
        //       fontWeight: FontWeight.bold,
        //       color: ColorManager.subText,
        //     ),
        //   ),
        //   decoration: _buildInputDecoration(context, hint),
        //   icon: Icon(TablerIcons.chevron_down),
        //   borderRadius: BorderRadius.circular(24),
        //   style: Theme.of(
        //     context,
        //   ).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.bold),
        //   items: items
        //       .map(
        //         (item) => DropdownMenuItem(
        //           value: item.value,
        //           child: Text(item.title),
        //         ),
        //       )
        //       .toList(),
        //   onChanged: (value) {},
        //   menuMaxHeight: context.height * 0.5,
        // ),
      ],
    );
  }

  // OutlineInputBorder _buildOutlinedInputPorder() {
  //   return OutlineInputBorder(
  //     borderSide: BorderSide(color: ColorManager.border),
  //     borderRadius: BorderRadius.circular(8),
  //   );
  // }

  // InputDecoration _buildInputDecoration(BuildContext context, String? hint) {
  //   return InputDecoration(
  //     hintText: hint,
  //     border: _buildOutlinedInputPorder(),
  //     enabledBorder: _buildOutlinedInputPorder(),
  //     focusedBorder: _buildOutlinedInputPorder(),
  //     errorBorder: _buildOutlinedInputPorder(),
  //     focusedErrorBorder: _buildOutlinedInputPorder(),
  //     disabledBorder: _buildOutlinedInputPorder(),
  //     filled: true,
  //     fillColor: ColorManager.white,
  //     hintStyle: Theme.of(
  //       context,
  //     ).textTheme.titleMedium!.copyWith(color: ColorManager.subText),
  //   );
  // }
}

class CustomDropDownItem {
  final String title;
  final String value;
  const CustomDropDownItem({required this.title, required this.value});
}
