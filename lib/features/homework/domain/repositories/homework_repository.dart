import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/homework.dart';

abstract class HomeworkRepository {
  Future<Either<Failure, List<Homework>>> getHomework(String childId);
}
