import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/attendance_record.dart';

abstract class AttendanceRepository {
  Future<Either<Failure, List<AttendanceRecord>>> getAttendance(String childId);
}
