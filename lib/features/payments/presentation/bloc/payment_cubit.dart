import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/payment.dart';
import '../../domain/usecases/get_payments.dart';
import '../../domain/usecases/make_payment.dart';

part 'payment_state.dart';

class PaymentCubit extends Cubit<PaymentState> {
  final GetPayments getPaymentsUseCase;
  final MakePayment makePaymentUseCase;

  PaymentCubit({
    required this.getPaymentsUseCase,
    required this.makePaymentUseCase,
  }) : super(PaymentInitial());

  Future<void> fetchPayments(String childId) async {
    emit(PaymentLoading());
    final result = await getPaymentsUseCase(childId);
    result.fold(
      (failure) => emit(PaymentError(failure.message)),
      (payments) => emit(PaymentLoaded(payments)),
    );
  }

  Future<void> processPayment({
    required String childId,
    required String feeId,
    required String feeTitle,
    required double amount,
    required String paymentMethod,
    required void Function() onSuccess,
  }) async {
    emit(PaymentProcessing());
    final result = await makePaymentUseCase(
      MakePaymentParams(
        childId: childId,
        feeId: feeId,
        feeTitle: feeTitle,
        amount: amount,
        paymentMethod: paymentMethod,
      ),
    );
    result.fold(
      (failure) => emit(PaymentError(failure.message)),
      (payment) {
        emit(PaymentSuccess(payment));
        onSuccess();
        // Reload payments after successful payment
        fetchPayments(childId);
      },
    );
  }
}
