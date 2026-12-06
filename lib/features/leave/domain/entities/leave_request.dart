import 'package:equatable/equatable.dart';

class LeaveRequest extends Equatable {
  final String id;
  final String childId;
  final String childName;
  final DateTime startDate;
  final DateTime endDate;
  final String reason;
  final String status;
  final DateTime appliedDate;

  const LeaveRequest({
    required this.id,
    required this.childId,
    required this.childName,
    required this.startDate,
    required this.endDate,
    required this.reason,
    required this.status,
    required this.appliedDate,
  });

  @override
  List<Object?> get props => [id, childId, childName, startDate, endDate, reason, status, appliedDate];
}
