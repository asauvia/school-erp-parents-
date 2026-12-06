import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/leave_request.dart';
import '../../domain/repositories/leave_repository.dart';
import '../datasources/leave_local_datasource.dart';

class LeaveRepositoryImpl implements LeaveRepository {
  final LeaveLocalDataSource localDataSource;

  LeaveRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<LeaveRequest>>> getLeaveRequests(String childId) async {
    try {
      final list = await localDataSource.getLeaveRequests(childId);
      return Right(list);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }

  @override
  Future<Either<Failure, LeaveRequest>> submitLeave(
    String childId,
    String childName,
    DateTime startDate,
    DateTime endDate,
    String reason,
  ) async {
    try {
      final request = await localDataSource.submitLeave(
        childId,
        childName,
        startDate,
        endDate,
        reason,
      );
      return Right(request);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }
}
