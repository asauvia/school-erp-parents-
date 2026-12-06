import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/notification.dart';
import '../../domain/usecases/get_notifications.dart';
import '../../domain/usecases/mark_notification_as_read.dart';
import '../../../../core/usecases/usecase.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final GetNotifications getNotificationsUseCase;
  final MarkNotificationAsRead markNotificationAsReadUseCase;

  NotificationCubit({
    required this.getNotificationsUseCase,
    required this.markNotificationAsReadUseCase,
  }) : super(NotificationInitial());

  Future<void> fetchNotifications() async {
    emit(NotificationLoading());
    final result = await getNotificationsUseCase(const NoParams());
    result.fold(
      (failure) => emit(NotificationError(failure.message)),
      (notifications) => emit(NotificationLoaded(notifications)),
    );
  }

  Future<void> markAsRead(String notificationId) async {
    final result = await markNotificationAsReadUseCase(notificationId);
    result.fold(
      (failure) => emit(NotificationError(failure.message)),
      (_) {
        final currentState = state;
        if (currentState is NotificationLoaded) {
          final updatedList = currentState.notifications.map((notif) {
            if (notif.id == notificationId) {
              return SchoolNotification(
                id: notif.id,
                title: notif.title,
                body: notif.body,
                timestamp: notif.timestamp,
                isRead: true,
                type: notif.type,
              );
            }
            return notif;
          }).toList();
          emit(NotificationLoaded(updatedList));
        }
      },
    );
  }
}
