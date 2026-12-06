import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/fee.dart';

abstract class FeeRepository {
  Future<Either<Failure, List<Fee>>> getFees(String childId);
  Future<Either<Failure, void>> updateFeeStatus(String childId, String feeId, String status);
}
