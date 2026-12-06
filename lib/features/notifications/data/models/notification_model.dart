import '../../domain/entities/notification.dart';

class SchoolNotificationModel extends SchoolNotification {
  const SchoolNotificationModel({
    required super.id,
    required super.title,
    required super.body,
    required super.timestamp,
    required super.isRead,
    required super.type,
  });

  factory SchoolNotificationModel.fromJson(Map<String, dynamic> json) {
    return SchoolNotificationModel(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isRead: json['isRead'] as bool,
      type: json['type'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
      'type': type,
    };
  }
}
