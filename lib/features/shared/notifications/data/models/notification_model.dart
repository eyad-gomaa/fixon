class NotificationModel {
  final String? id;
  final String? type;
  final String? readAt;
  final bool? isRead;
  final NotificationData? data;

  NotificationModel({this.id, this.type, this.readAt, this.isRead, this.data});
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      type: json['type'],
      readAt: json['read_at'],
      isRead: json['is_read'],
      data: json["data"] != null
          ? NotificationData.fromJson(json["data"])
          : null,
    );
  }

  factory NotificationModel.dummy() {
    return NotificationModel(
      id: "1",
      type: "test",
      readAt: " ",
      isRead: true,
      data: NotificationData(title: "title", body: "body"),
    );
  }
}

class NotificationData {
  final String? title;
  final String? body;

  NotificationData({required this.title, required this.body});
  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(title: json["title"], body: json["body"]);
  }
}
