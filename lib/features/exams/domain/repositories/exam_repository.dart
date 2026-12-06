import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/exam.dart';

abstract class ExamRepository {
  Future<Either<Failure, List<Exam>>> getExams();
}
