import 'package:equatable/equatable.dart';

class Fee extends Equatable {
  final String id;
  final String title;
  final double amount;
  final DateTime dueDate;
  final String status;

  const Fee({
    required this.id,
    required this.title,
    required this.amount,
    required this.dueDate,
    required this.status,
  });

  @override
  List<Object?> get props => [id, title, amount, dueDate, status];
}
