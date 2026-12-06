import 'package:equatable/equatable.dart';

class Homework extends Equatable {
  final String id;
  final String subject;
  final String title;
  final String description;
  final DateTime dueDate;
  final String status;
  final String? grade;

  const Homework({
    required this.id,
    required this.subject,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.status,
    this.grade,
  });

  @override
  List<Object?> get props => [id, subject, title, description, dueDate, status, grade];
}
