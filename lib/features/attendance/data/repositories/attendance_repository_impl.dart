import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/attendance_record.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../datasources/attendance_local_datasource.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final AttendanceLocalDataSource localDataSource;

  AttendanceRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<AttendanceRecord>>> getAttendance(String childId) async {
    try {
      final records = await localDataSource.getAttendance(childId);
      return Right(records);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }
}
