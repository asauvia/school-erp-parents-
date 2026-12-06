import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/extensions/date_extensions.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../children/presentation/bloc/child_cubit.dart';
import '../bloc/leave_cubit.dart';

class LeavePage extends StatefulWidget {
  const LeavePage({super.key});

  @override
  State<LeavePage> createState() => _LeavePageState();
}

class _LeavePageState extends State<LeavePage> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final childState = context.read<ChildCubit>().state;
    if (childState is ChildLoaded) {
      context.read<LeaveCubit>().fetchLeaveRequests(childState.selectedChild.id);
    }
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  void _showApplyLeaveSheet(String childId, String childName) {
    _reasonController.clear();
    setState(() {
      _startDate = null;
      _endDate = null;
    });

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (stfContext, setStateStf) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Apply Student Leave', style: AppTextStyles.h3),
                  const SizedBox(height: AppSpacing.md),
                  // Date range selector row
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 90)),
                            );
                            if (picked != null) {
                              setStateStf(() {
                                _startDate = picked;
                                if (_endDate == null || _endDate!.isBefore(picked)) {
                                  _endDate = picked;
                                }
                              });
                            }
                          },
                          child: Text(
                            _startDate == null ? 'Start Date' : _startDate!.formatToString('dd MMM'),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () async {
                            if (_startDate == null) {
                              context.showSnackBar('Please select start date first.');
                              return;
                            }
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: _startDate!,
                              firstDate: _startDate!,
                              lastDate: DateTime.now().add(const Duration(days: 90)),
                            );
                            if (picked != null) {
                              setStateStf(() {
                                _endDate = picked;
                              });
                            }
                          },
                          child: Text(
                            _endDate == null ? 'End Date' : _endDate!.formatToString('dd MMM'),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _reasonController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Reason for absence',
                      alignLabelWithHint: true,
                    ),
                    validator: (val) => Validators.validateRequired(val, 'Reason'),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: BlocBuilder<LeaveCubit, LeaveState>(
                      builder: (context, leaveState) {
                        final isSubmitting = leaveState is LeaveSubmitting;

                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: isSubmitting
                              ? null
                              : () {
                                  if (_startDate == null || _endDate == null) {
                                    context.showSnackBar('Please pick leave dates.');
                                    return;
                                  }
                                  if (_formKey.currentState?.validate() ?? false) {
                                    context.read<LeaveCubit>().requestLeave(
                                          childId: childId,
                                          childName: childName,
                                          startDate: _startDate!,
                                          endDate: _endDate!,
                                          reason: _reasonController.text.trim(),
                                          onSuccess: () {
                                            context.showSnackBar('Leave applied successfully.');
                                            Navigator.pop(sheetContext);
                                            _loadData();
                                          },
                                        );
                                  }
                                },
                          child: isSubmitting
                              ? const CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white))
                              : const Text('Submit Request'),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChildCubit, ChildState>(
      builder: (context, childState) {
        if (childState is ChildLoaded) {
          final child = childState.selectedChild;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Leave Requests'),
            ),
            floatingActionButton: FloatingActionButton.extended(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              onPressed: () => _showApplyLeaveSheet(child.id, child.name),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Apply Leave'),
            ),
            body: SafeArea(
              top: false,
              child: BlocBuilder<LeaveCubit, LeaveState>(
              builder: (context, state) {
                if (state is LeaveLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is LeaveError) {
                  return Center(child: Text(state.message));
                }

                if (state is LeaveLoaded) {
                  final requests = state.requests;

                  if (requests.isEmpty) {
                    return const Center(child: Text('No leave applications submitted yet.'));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: requests.length,
                    itemBuilder: (context, index) {
                      final req = requests[index];
                      final isApproved = req.status.toLowerCase() == 'approved';

                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${req.startDate.formatToString("dd MMM")} - ${req.endDate.formatToString("dd MMM, yyyy")}',
                                    style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: (isApproved ? AppColors.secondary : AppColors.accent).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      req.status,
                                      style: AppTextStyles.caption.copyWith(
                                        color: isApproved ? AppColors.secondary : AppColors.accent,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                req.reason,
                                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondaryLight),
                              ),
                              const Divider(height: AppSpacing.lg),
                              Text(
                                'Applied on: ${req.appliedDate.formatToString()}',
                                style: AppTextStyles.caption.copyWith(color: AppColors.textPlaceholderLight),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }

                return const SizedBox.shrink();
              },
              ),
            ),
          );
        }
        return const Scaffold(body: Center(child: Text('No active child selected.')));
      },
    );
  }
}
