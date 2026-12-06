import 'package:equatable/equatable.dart';

class ExamScheduleItem extends Equatable {
  final DateTime date;
  final String subject;
  final String time;
  final String room;

  const ExamScheduleItem({
    required this.date,
    required this.subject,
    required this.time,
    required this.room,
  });

  @override
  List<Object?> get props => [date, subject, time, room];
}

class Exam extends Equatable {
  final String id;
  final String title;
  final DateTime startDate;
  final DateTime endDate;
  final String status;
  final List<ExamScheduleItem> schedule;

  const Exam({
    required this.id,
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.schedule,
  });

  @override
  List<Object?> get props => [id, title, startDate, endDate, status, schedule];
}
