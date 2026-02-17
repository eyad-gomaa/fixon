import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/shared/notifications/data/repos/notifications_repo.dart';
import 'package:fixon/features/shared/notifications/presentation/view/manager/cubit/notifications_cubit.dart';
import 'package:fixon/features/shared/notifications/presentation/view/widgets/notifications_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationsCubit(getIt<NotificationsRepo>()),
      child: Scaffold(
        appBar: CustomAppBar(title: "notifications".tr()),
        body: const NotificationsViewBody(),
      ),
    );
  }
}
