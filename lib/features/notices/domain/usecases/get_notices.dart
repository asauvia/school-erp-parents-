import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/notice.dart';
import '../repositories/notice_repository.dart';

class GetNotices implements UseCase<List<Notice>, NoParams> {
  final NoticeRepository repository;

  GetNotices(this.repository);

  @override
  Future<Either<Failure, List<Notice>>> call(NoParams params) async {
    return await repository.getNotices();
  }
}
