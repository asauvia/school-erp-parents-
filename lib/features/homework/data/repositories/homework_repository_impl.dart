import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/homework.dart';
import '../../domain/repositories/homework_repository.dart';
import '../datasources/homework_local_datasource.dart';

class HomeworkRepositoryImpl implements HomeworkRepository {
  final HomeworkLocalDataSource localDataSource;

  HomeworkRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Homework>>> getHomework(String childId) async {
    try {
      final list = await localDataSource.getHomework(childId);
      return Right(list);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }
}
