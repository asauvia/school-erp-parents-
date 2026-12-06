import '../../../../data/dummy/dummy_notifications.dart';
import '../../../../data/common/data_constants.dart';
import '../models/notification_model.dart';

abstract class NotificationLocalDataSource {
  Future<List<SchoolNotificationModel>> getNotifications();
  Future<void> markAsRead(String notificationId);
}

class NotificationLocalDataSourceImpl implements NotificationLocalDataSource {
  @override
  Future<List<SchoolNotificationModel>> getNotifications() async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    return dummyNotificationsList.map((json) => SchoolNotificationModel.fromJson(json)).toList();
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    final index = dummyNotificationsList.indexWhere((item) => item['id'] == notificationId);
    if (index != -1) {
      dummyNotificationsList[index]['isRead'] = true;
    }
  }
}
