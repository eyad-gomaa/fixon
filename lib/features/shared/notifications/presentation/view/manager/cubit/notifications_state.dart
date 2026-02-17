import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/notifications/data/models/notification_model.dart';

class NotificationsState {
  final List<NotificationModel> notifications;
  final CubitState? getNotificationsStatus;
  final String? message;
  NotificationsState({
    this.notifications = const [],
    this.getNotificationsStatus = CubitState.initial,
    this.message,
  });
  NotificationsState copyWith({
    List<NotificationModel>? notifications,
    CubitState? getNotificationsStatus,
    String? message,
  }) {
    return NotificationsState(
      notifications: notifications ?? this.notifications,
      getNotificationsStatus:
          getNotificationsStatus ?? this.getNotificationsStatus,
      message: message ?? this.message,
    );
  }
}
