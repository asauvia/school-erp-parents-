import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/fee.dart';
import '../../domain/repositories/fee_repository.dart';
import '../datasources/fee_local_datasource.dart';

class FeeRepositoryImpl implements FeeRepository {
  final FeeLocalDataSource localDataSource;

  FeeRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Fee>>> getFees(String childId) async {
    try {
      final list = await localDataSource.getFees(childId);
      return Right(list);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }

  @override
  Future<Either<Failure, void>> updateFeeStatus(String childId, String feeId, String status) async {
    try {
      await localDataSource.updateFeeStatus(childId, feeId, status);
      return const Right(null);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }
}
