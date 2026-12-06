import 'package:equatable/equatable.dart';

class Payment extends Equatable {
  final String id;
  final String feeId;
  final String feeTitle;
  final double amountPaid;
  final DateTime paymentDate;
  final String paymentMethod;
  final String transactionRef;
  final String status;

  const Payment({
    required this.id,
    required this.feeId,
    required this.feeTitle,
    required this.amountPaid,
    required this.paymentDate,
    required this.paymentMethod,
    required this.transactionRef,
    required this.status,
  });

  @override
  List<Object?> get props => [
        id,
        feeId,
        feeTitle,
        amountPaid,
        paymentDate,
        paymentMethod,
        transactionRef,
        status,
      ];
}
