import 'package:equatable/equatable.dart';

class SchoolNotification extends Equatable {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final bool isRead;
  final String type;

  const SchoolNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    required this.isRead,
    required this.type,
  });

  @override
  List<Object?> get props => [id, title, body, timestamp, isRead, type];
}
