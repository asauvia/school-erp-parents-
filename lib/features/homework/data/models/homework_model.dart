import '../../domain/entities/homework.dart';

class HomeworkModel extends Homework {
  const HomeworkModel({
    required super.id,
    required super.subject,
    required super.title,
    required super.description,
    required super.dueDate,
    required super.status,
    super.grade,
  });

  factory HomeworkModel.fromJson(Map<String, dynamic> json) {
    return HomeworkModel(
      id: json['id'] as String,
      subject: json['subject'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      dueDate: DateTime.parse(json['dueDate'] as String),
      status: json['status'] as String,
      grade: json['grade'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject': subject,
      'title': title,
      'description': description,
      'dueDate': dueDate.toIso8601String().substring(0, 10),
      'status': status,
      'grade': grade,
    };
  }
}
