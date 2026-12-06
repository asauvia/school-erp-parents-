import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/mark.dart';
import '../../domain/repositories/marks_repository.dart';
import '../datasources/marks_local_datasource.dart';

class MarksRepositoryImpl implements MarksRepository {
  final MarksLocalDataSource localDataSource;

  MarksRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<ExamResultReport>>> getMarks(String childId) async {
    try {
      final list = await localDataSource.getMarks(childId);
      return Right(list);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }
}
