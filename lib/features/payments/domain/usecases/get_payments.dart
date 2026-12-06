import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/payment.dart';
import '../repositories/payment_repository.dart';

class GetPayments implements UseCase<List<Payment>, String> {
  final PaymentRepository repository;

  GetPayments(this.repository);

  @override
  Future<Either<Failure, List<Payment>>> call(String childId) async {
    return await repository.getPayments(childId);
  }
}
