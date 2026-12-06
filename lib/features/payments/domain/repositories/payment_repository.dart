import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/payment.dart';

abstract class PaymentRepository {
  Future<Either<Failure, List<Payment>>> getPayments(String childId);
  Future<Either<Failure, Payment>> makePayment(
    String childId,
    String feeId,
    String feeTitle,
    double amount,
    String paymentMethod,
  );
}
