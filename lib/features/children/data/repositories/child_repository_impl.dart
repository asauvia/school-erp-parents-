import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/child.dart';
import '../../domain/repositories/child_repository.dart';
import '../datasources/child_local_datasource.dart';

class ChildRepositoryImpl implements ChildRepository {
  final ChildLocalDataSource localDataSource;

  ChildRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Child>>> getChildren() async {
    try {
      final children = await localDataSource.getChildren();
      return Right(children);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }
}
