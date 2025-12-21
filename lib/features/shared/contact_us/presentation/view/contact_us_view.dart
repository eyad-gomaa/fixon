import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/shared/contact_us/presentation/view/widgets/contact_us_view_body.dart';
import 'package:flutter/material.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "contact_us".tr()),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ContactUsViewBody(),
      ),
    );
  }
}
