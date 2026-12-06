import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_local_datasource.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  final NoticeLocalDataSource localDataSource;

  NoticeRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Notice>>> getNotices() async {
    try {
      final list = await localDataSource.getNotices();
      return Right(list);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }
}
