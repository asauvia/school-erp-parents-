import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/payment.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_local_datasource.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentLocalDataSource localDataSource;

  PaymentRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Payment>>> getPayments(String childId) async {
    try {
      final list = await localDataSource.getPayments(childId);
      return Right(list);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }

  @override
  Future<Either<Failure, Payment>> makePayment(
    String childId,
    String feeId,
    String feeTitle,
    double amount,
    String paymentMethod,
  ) async {
    try {
      final payment = await localDataSource.makePayment(
        childId,
        feeId,
        feeTitle,
        amount,
        paymentMethod,
      );
      return Right(payment);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }
}
