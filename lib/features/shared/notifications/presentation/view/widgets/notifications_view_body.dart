import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/padding_widget_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/card_decoration.dart';
import 'package:fixon/core/widgets/custom_pagination.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/shared/notifications/data/models/notification_model.dart';
import 'package:fixon/features/shared/notifications/presentation/view/manager/cubit/notifications_cubit.dart';
import 'package:fixon/features/shared/notifications/presentation/view/manager/cubit/notifications_state.dart';
import 'package:fixon/features/shared/notifications/presentation/view/widgets/notification_card.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class NotificationsViewBody extends StatelessWidget {
  const NotificationsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          return CustomPagination(
            itemBuilder: (item) => NotificationCard(
              notification: item ?? NotificationModel.dummy(),
            ),
            onLoadPage: (page) =>
                context.read<NotificationsCubit>().getNotifications(page),
            listType: ListType.vertical,
          );
        },
      ),
    );
  }
}
