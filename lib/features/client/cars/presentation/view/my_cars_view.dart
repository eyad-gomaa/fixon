import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/my_cars_view_body.dart';
import 'package:flutter/material.dart';

class MyCarsView extends StatelessWidget {
  const MyCarsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: const MyCarsViewBody(), appBar: CustomAppBar(title: "my_cars".tr()));
  }
}


