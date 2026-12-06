import '../../domain/entities/payment.dart';

class PaymentModel extends Payment {
  const PaymentModel({
    required super.id,
    required super.feeId,
    required super.feeTitle,
    required super.amountPaid,
    required super.paymentDate,
    required super.paymentMethod,
    required super.transactionRef,
    required super.status,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] as String,
      feeId: json['feeId'] as String,
      feeTitle: json['feeTitle'] as String,
      amountPaid: (json['amountPaid'] as num).toDouble(),
      paymentDate: DateTime.parse(json['paymentDate'] as String),
      paymentMethod: json['paymentMethod'] as String,
      transactionRef: json['transactionRef'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'feeId': feeId,
      'feeTitle': feeTitle,
      'amountPaid': amountPaid,
      'paymentDate': paymentDate.toIso8601String().substring(0, 10),
      'paymentMethod': paymentMethod,
      'transactionRef': transactionRef,
      'status': status,
    };
  }
}
