import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/shared/notifications/presentation/view/widgets/notifications_view_body.dart';
import 'package:flutter/material.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "notifications".tr()),
      body: const NotificationsViewBody(),
    );
  }
}