import '../../domain/entities/exam.dart';

class ExamScheduleItemModel extends ExamScheduleItem {
  const ExamScheduleItemModel({
    required super.date,
    required super.subject,
    required super.time,
    required super.room,
  });

  factory ExamScheduleItemModel.fromJson(Map<String, dynamic> json) {
    return ExamScheduleItemModel(
      date: DateTime.parse(json['date'] as String),
      subject: json['subject'] as String,
      time: json['time'] as String,
      room: json['room'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String().substring(0, 10),
      'subject': subject,
      'time': time,
      'room': room,
    };
  }
}

class ExamModel extends Exam {
  const ExamModel({
    required super.id,
    required super.title,
    required super.startDate,
    required super.endDate,
    required super.status,
    required List<ExamScheduleItemModel> super.schedule,
  });

  factory ExamModel.fromJson(Map<String, dynamic> json) {
    final list = (json['schedule'] as List? ?? []);
    return ExamModel(
      id: json['id'] as String,
      title: json['title'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      status: json['status'] as String,
      schedule: list.map((item) => ExamScheduleItemModel.fromJson(item as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'startDate': startDate.toIso8601String().substring(0, 10),
      'endDate': endDate.toIso8601String().substring(0, 10),
      'status': status,
      'schedule': schedule.map((item) => (item as ExamScheduleItemModel).toJson()).toList(),
    };
  }
}
