import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/fee.dart';
import '../repositories/fee_repository.dart';

class GetFees implements UseCase<List<Fee>, String> {
  final FeeRepository repository;

  GetFees(this.repository);

  @override
  Future<Either<Failure, List<Fee>>> call(String childId) async {
    return await repository.getFees(childId);
  }
}
