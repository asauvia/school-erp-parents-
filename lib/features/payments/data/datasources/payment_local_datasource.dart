import 'dart:math';
import '../../../../data/dummy/dummy_payments.dart';
import '../../../../data/common/data_constants.dart';
import '../models/payment_model.dart';

abstract class PaymentLocalDataSource {
  Future<List<PaymentModel>> getPayments(String childId);
  Future<PaymentModel> makePayment(
    String childId,
    String feeId,
    String feeTitle,
    double amount,
    String paymentMethod,
  );
}

class PaymentLocalDataSourceImpl implements PaymentLocalDataSource {
  @override
  Future<List<PaymentModel>> getPayments(String childId) async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    final list = dummyPaymentsMap[childId] ?? [];
    return list.map((json) => PaymentModel.fromJson(json)).toList();
  }

  @override
  Future<PaymentModel> makePayment(
    String childId,
    String feeId,
    String feeTitle,
    double amount,
    String paymentMethod,
  ) async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));

    final randomRef = 'TXN_${Random().nextInt(90000000) + 10000000}';
    final paymentMap = {
      'id': 'pay_${Random().nextInt(9000) + 1000}',
      'feeId': feeId,
      'feeTitle': feeTitle,
      'amountPaid': amount,
      'paymentDate': DateTime.now().toIso8601String().substring(0, 10),
      'paymentMethod': paymentMethod,
      'transactionRef': randomRef,
      'status': 'Success',
    };

    if (!dummyPaymentsMap.containsKey(childId)) {
      dummyPaymentsMap[childId] = [];
    }
    dummyPaymentsMap[childId]!.insert(0, paymentMap);

    return PaymentModel.fromJson(paymentMap);
  }
}
