import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/leave_request.dart';

abstract class LeaveRepository {
  Future<Either<Failure, List<LeaveRequest>>> getLeaveRequests(String childId);
  Future<Either<Failure, LeaveRequest>> submitLeave(
    String childId,
    String childName,
    DateTime startDate,
    DateTime endDate,
    String reason,
  );
}
