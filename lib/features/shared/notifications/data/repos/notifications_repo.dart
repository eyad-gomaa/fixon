import 'package:dartz/dartz.dart';
import 'package:fixon/core/models/pagination_response.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/features/shared/notifications/data/models/notification_model.dart';

class NotificationsRepo {
  final ApiService apiService;
  NotificationsRepo({required this.apiService});
  Future<PaginationResponse<NotificationModel>> getNotifications(
    int? page,
  ) async {
    final response = await apiService.request(
      endPoint: '/notifications',
      method: RequestMethod.get,
      queryParameters: {if (page != null) 'page': page},
      transform: (json) => PaginationResponse.fromJson(
        json['body']["notifications"] as Map<String, dynamic>,
        (json) => NotificationModel.fromJson(json),
      ),
    );
    return response;
  }
    
}
