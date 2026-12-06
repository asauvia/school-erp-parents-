import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../children/presentation/bloc/child_cubit.dart';
import '../bloc/marks_cubit.dart';

class MarksPage extends StatefulWidget {
  const MarksPage({super.key});

  @override
  State<MarksPage> createState() => _MarksPageState();
}

class _MarksPageState extends State<MarksPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final childState = context.read<ChildCubit>().state;
      if (childState is ChildLoaded) {
        context.read<MarksCubit>().fetchMarks(childState.selectedChild.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Cards'),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<ChildCubit, ChildState>(
        builder: (context, childState) {
          if (childState is ChildLoaded) {
            return BlocBuilder<MarksCubit, MarksState>(
              builder: (context, state) {
                if (state is MarksLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is MarksError) {
                  return Center(child: Text(state.message));
                }

                if (state is MarksLoaded) {
                  final reports = state.reports;

                  if (reports.isEmpty) {
                    return const Center(child: Text('No report cards published yet.'));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: reports.length,
                    itemBuilder: (context, index) {
                      final report = reports[index];

                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                report.examTitle,
                                style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              (() {
                                final totalObtained = report.results.fold<double>(0.0, (sum, item) => sum + item.marksObtained);
                                final totalMax = report.results.fold<double>(0.0, (sum, item) => sum + item.maxMarks);
                                final totalPercentage = (totalObtained / totalMax) * 100;

                                return Container(
                                  padding: const EdgeInsets.all(AppSpacing.md),
                                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.06),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: AppColors.primary.withOpacity(0.15)),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Grand Total Marks',
                                            style: AppTextStyles.caption.copyWith(color: AppColors.textSecondaryLight),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${totalObtained.toStringAsFixed(1)} / ${totalMax.toStringAsFixed(0)}',
                                            style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold, color: AppColors.primary),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            'Aggregate %',
                                            style: AppTextStyles.caption.copyWith(color: AppColors.textSecondaryLight),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${totalPercentage.toStringAsFixed(1)}%',
                                            style: AppTextStyles.titleLarge.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: totalPercentage >= 85 ? AppColors.secondary : AppColors.accent,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              }()),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: report.results.length,
                                itemBuilder: (context, rIndex) {
                                  final result = report.results[rIndex];
                                  final percentage = (result.marksObtained / result.maxMarks) * 100;

                                  return Container(
                                    margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                                    padding: const EdgeInsets.all(AppSpacing.sm),
                                    decoration: BoxDecoration(
                                      color: AppColors.backgroundLight.withOpacity(0.5),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: AppColors.borderLight),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              result.subject,
                                              style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
                                            ),
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: _getGradeColor(result.grade).withOpacity(0.1),
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                'Grade ${result.grade}',
                                                style: AppTextStyles.caption.copyWith(
                                                  color: _getGradeColor(result.grade),
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: AppSpacing.xs),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Marks: ${result.marksObtained} / ${result.maxMarks}',
                                              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondaryLight),
                                            ),
                                            Text(
                                              '${percentage.toStringAsFixed(1)}%',
                                              style: AppTextStyles.bodyMedium.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: _getGradeColor(result.grade),
                                              ),
                                            ),
                                          ],
                                        ),
                                        if (result.remarks.isNotEmpty) ...[
                                          const SizedBox(height: 4),
                                          Text(
                                            'Remarks: ${result.remarks}',
                                            style: AppTextStyles.caption.copyWith(
                                              fontStyle: FontStyle.italic,
                                              color: AppColors.textPlaceholderLight,
                                            ),
                                          ),
                                        ]
                                      ],
                                    ),
                                  );
                                },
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
            );
          }
          return const SizedBox.shrink();
        },
        ),
      ),
    );
  }

  Color _getGradeColor(String grade) {
    if (grade.startsWith('A')) return AppColors.secondary;
    if (grade.startsWith('B')) return AppColors.primary;
    if (grade.startsWith('C')) return AppColors.accent;
    return AppColors.error;
  }
}
