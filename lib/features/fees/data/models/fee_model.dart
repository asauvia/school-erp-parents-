import '../../domain/entities/fee.dart';

class FeeModel extends Fee {
  const FeeModel({
    required super.id,
    required super.title,
    required super.amount,
    required super.dueDate,
    required super.status,
  });

  factory FeeModel.fromJson(Map<String, dynamic> json) {
    return FeeModel(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      dueDate: DateTime.parse(json['dueDate'] as String),
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'dueDate': dueDate.toIso8601String().substring(0, 10),
      'status': status,
    };
  }
}
