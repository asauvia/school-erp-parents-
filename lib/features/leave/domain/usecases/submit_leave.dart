import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/leave_request.dart';
import '../repositories/leave_repository.dart';

class SubmitLeave implements UseCase<LeaveRequest, SubmitLeaveParams> {
  final LeaveRepository repository;

  SubmitLeave(this.repository);

  @override
  Future<Either<Failure, LeaveRequest>> call(SubmitLeaveParams params) async {
    return await repository.submitLeave(
      params.childId,
      params.childName,
      params.startDate,
      params.endDate,
      params.reason,
    );
  }
}

class SubmitLeaveParams extends Equatable {
  final String childId;
  final String childName;
  final DateTime startDate;
  final DateTime endDate;
  final String reason;

  const SubmitLeaveParams({
    required this.childId,
    required this.childName,
    required this.startDate,
    required this.endDate,
    required this.reason,
  });

  @override
  List<Object?> get props => [childId, childName, startDate, endDate, reason];
}
