import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/leave_request.dart';
import '../repositories/leave_repository.dart';

class GetLeaveRequests implements UseCase<List<LeaveRequest>, String> {
  final LeaveRepository repository;

  GetLeaveRequests(this.repository);

  @override
  Future<Either<Failure, List<LeaveRequest>>> call(String childId) async {
    return await repository.getLeaveRequests(childId);
  }
}
