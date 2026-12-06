import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/exam.dart';
import '../repositories/exam_repository.dart';

class GetExams implements UseCase<List<Exam>, NoParams> {
  final ExamRepository repository;

  GetExams(this.repository);

  @override
  Future<Either<Failure, List<Exam>>> call(NoParams params) async {
    return await repository.getExams();
  }
}
