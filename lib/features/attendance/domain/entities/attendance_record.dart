import 'package:equatable/equatable.dart';

class AttendanceRecord extends Equatable {
  final DateTime date;
  final String status;
  final String remarks;

  const AttendanceRecord({
    required this.date,
    required this.status,
    required this.remarks,
  });

  @override
  List<Object?> get props => [date, status, remarks];
}
