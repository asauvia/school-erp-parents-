import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/payment.dart';
import '../repositories/payment_repository.dart';

class MakePayment implements UseCase<Payment, MakePaymentParams> {
  final PaymentRepository repository;

  MakePayment(this.repository);

  @override
  Future<Either<Failure, Payment>> call(MakePaymentParams params) async {
    return await repository.makePayment(
      params.childId,
      params.feeId,
      params.feeTitle,
      params.amount,
      params.paymentMethod,
    );
  }
}

class MakePaymentParams extends Equatable {
  final String childId;
  final String feeId;
  final String feeTitle;
  final double amount;
  final String paymentMethod;

  const MakePaymentParams({
    required this.childId,
    required this.feeId,
    required this.feeTitle,
    required this.amount,
    required this.paymentMethod,
  });

  @override
  List<Object?> get props => [childId, feeId, feeTitle, amount, paymentMethod];
}
