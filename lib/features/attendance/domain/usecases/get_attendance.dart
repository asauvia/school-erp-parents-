import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/attendance_record.dart';
import '../repositories/attendance_repository.dart';

class GetAttendance implements UseCase<List<AttendanceRecord>, String> {
  final AttendanceRepository repository;

  GetAttendance(this.repository);

  @override
  Future<Either<Failure, List<AttendanceRecord>>> call(String childId) async {
    return await repository.getAttendance(childId);
  }
}
