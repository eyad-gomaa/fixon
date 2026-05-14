import 'package:bloc/bloc.dart';
import 'package:fixon/core/models/pagination_response.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/shared/notifications/data/models/notification_model.dart';
import 'package:fixon/features/shared/notifications/data/repos/notifications_repo.dart';
import 'package:fixon/features/shared/notifications/presentation/view/manager/cubit/notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this.notificationsRepo) : super(NotificationsState());
  final NotificationsRepo notificationsRepo;
  Future<PaginationResponse<NotificationModel>> getNotifications(
    int? page,
  ) async {
    emit(state.copyWith(getNotificationsStatus: CubitState.loading));
    final notifications = await notificationsRepo.getNotifications(page);
    emit(
      state.copyWith(
        getNotificationsStatus: CubitState.success,
        notifications: notifications.data,
      ),
    );
    return notifications;
  }
}
