import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/extensions/date_extensions.dart';
import '../../../../core/extensions/num_extensions.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../children/presentation/bloc/child_cubit.dart';
import '../bloc/fee_cubit.dart';
import '../../../payments/presentation/bloc/payment_cubit.dart';

class FeesPage extends StatefulWidget {
  const FeesPage({super.key});

  @override
  State<FeesPage> createState() => _FeesPageState();
}

class _FeesPageState extends State<FeesPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final childState = context.read<ChildCubit>().state;
    if (childState is ChildLoaded) {
      final childId = childState.selectedChild.id;
      context.read<FeeCubit>().fetchFees(childId);
      context.read<PaymentCubit>().fetchPayments(childId);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _payFee(String childId, String feeId, String title, double amount) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Confirm Payment', style: AppTextStyles.h3),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'You are paying $title outstanding fees.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondaryLight),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Amount:', style: AppTextStyles.bodyLarge),
                  Text(
                    amount.toCurrency(),
                    style: AppTextStyles.h3.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: BlocBuilder<PaymentCubit, PaymentState>(
                  builder: (context, payState) {
                    final isProcessing = payState is PaymentProcessing;

                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: isProcessing
                          ? null
                          : () {
                              context.read<PaymentCubit>().processPayment(
                                    childId: childId,
                                    feeId: feeId,
                                    feeTitle: title,
                                    amount: amount,
                                    paymentMethod: 'Credit Card',
                                    onSuccess: () {
                                      context.showSnackBar('Payment Successful!');
                                      Navigator.pop(sheetContext);
                                      _loadData();
                                    },
                                  );
                            },
                      child: isProcessing
                          ? const CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white))
                          : const Text('Pay Now'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fees & Payments'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Invoices'),
            Tab(text: 'Transaction Logs'),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<ChildCubit, ChildState>(
        builder: (context, childState) {
          if (childState is ChildLoaded) {
            final child = childState.selectedChild;

            return TabBarView(
              controller: _tabController,
              children: [
                // Invoices Tab
                BlocBuilder<FeeCubit, FeeState>(
                  builder: (context, state) {
                    if (state is FeeLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is FeeError) {
                      return Center(child: Text(state.message));
                    }

                    if (state is FeeLoaded) {
                      final unpaid = state.fees.where((item) => item.status == 'Unpaid').toList();
                      final paid = state.fees.where((item) => item.status == 'Paid').toList();
                      final double outstandingBalance = unpaid.fold(0.0, (val, item) => val + item.amount);

                      return SingleChildScrollView(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Card(
                              color: AppColors.primary.withOpacity(0.04),
                              child: Padding(
                                padding: const EdgeInsets.all(AppSpacing.lg),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Outstanding Balance', style: AppTextStyles.bodyMedium),
                                        const SizedBox(height: 4),
                                        Text(
                                          outstandingBalance.toCurrency(),
                                          style: AppTextStyles.h2.copyWith(
                                            color: outstandingBalance > 0 ? AppColors.error : AppColors.secondary,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Icon(Icons.account_balance_wallet_outlined, size: 40, color: AppColors.primary),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'UNPAID INVOICES',
                              style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary, letterSpacing: 1.1),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            if (unpaid.isEmpty)
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                                child: Center(child: Text('All fees are fully paid!')),
                              )
                            else
                              ...unpaid.map((fee) => Card(
                                    child: ListTile(
                                      title: Text(fee.title, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                                      subtitle: Text('Due: ${fee.dueDate.formatToString()}'),
                                      trailing: TextButton(
                                        style: TextButton.styleFrom(
                                          foregroundColor: Colors.white,
                                          backgroundColor: AppColors.primary,
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                        ),
                                        onPressed: () => _payFee(child.id, fee.id, fee.title, fee.amount),
                                        child: Text(fee.amount.toCurrency()),
                                      ),
                                    ),
                                  )),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'PAID HISTORY',
                              style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary, letterSpacing: 1.1),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            if (paid.isEmpty)
                              const Center(child: Text('No paid records.'))
                            else
                              ...paid.map((fee) => Card(
                                    child: ListTile(
                                      title: Text(fee.title),
                                      subtitle: Text('Due: ${fee.dueDate.formatToString()}'),
                                      trailing: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: AppColors.secondary.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          'PAID',
                                          style: AppTextStyles.caption.copyWith(color: AppColors.secondary, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ),
                                  )),
                          ],
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),

                // Transaction Logs Tab
                BlocBuilder<PaymentCubit, PaymentState>(
                  builder: (context, state) {
                    if (state is PaymentLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is PaymentError) {
                      return Center(child: Text(state.message));
                    }

                    if (state is PaymentLoaded) {
                      final payments = state.payments;

                      if (payments.isEmpty) {
                        return const Center(child: Text('No transaction logs recorded.'));
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        itemCount: payments.length,
                        itemBuilder: (context, index) {
                          final pay = payments[index];

                          return Card(
                            child: ListTile(
                              leading: const Icon(Icons.check_circle_outline_rounded, color: AppColors.secondary, size: 28),
                              title: Text(pay.feeTitle, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 2),
                                  Text('Ref: ${pay.transactionRef}'),
                                  Text(pay.paymentDate.formatToString()),
                                ],
                              ),
                              trailing: Text(
                                pay.amountPaid.toCurrency(),
                                style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold, color: AppColors.secondary),
                              ),
                            ),
                          );
                        },
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
        ),
      ),
    );
  }
}
