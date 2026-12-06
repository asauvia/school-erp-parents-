import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/mark.dart';

abstract class MarksRepository {
  Future<Either<Failure, List<ExamResultReport>>> getMarks(String childId);
}
