import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/homework.dart';
import '../repositories/homework_repository.dart';

class GetHomework implements UseCase<List<Homework>, String> {
  final HomeworkRepository repository;

  GetHomework(this.repository);

  @override
  Future<Either<Failure, List<Homework>>> call(String childId) async {
    return await repository.getHomework(childId);
  }
}
