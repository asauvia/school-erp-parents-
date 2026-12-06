import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/mark.dart';
import '../repositories/marks_repository.dart';

class GetMarks implements UseCase<List<ExamResultReport>, String> {
  final MarksRepository repository;

  GetMarks(this.repository);

  @override
  Future<Either<Failure, List<ExamResultReport>>> call(String childId) async {
    return await repository.getMarks(childId);
  }
}
