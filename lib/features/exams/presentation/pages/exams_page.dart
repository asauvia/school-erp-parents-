import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/extensions/date_extensions.dart';
import '../bloc/exam_cubit.dart';

class ExamsPage extends StatefulWidget {
  const ExamsPage({super.key});

  @override
  State<ExamsPage> createState() => _ExamsPageState();
}

class _ExamsPageState extends State<ExamsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExamCubit>().fetchExams();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exams & Timetable'),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<ExamCubit, ExamState>(
        builder: (context, state) {
          if (state is ExamLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ExamError) {
            return Center(child: Text(state.message));
          }

          if (state is ExamLoaded) {
            final exams = state.exams;

            return ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: exams.length,
              itemBuilder: (context, index) {
                final exam = exams[index];
                final isUpcoming = exam.status.toLowerCase() == 'upcoming';

                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                exam.title,
                                style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: (isUpcoming ? AppColors.primary : AppColors.secondary).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                exam.status,
                                style: AppTextStyles.caption.copyWith(
                                  color: isUpcoming ? AppColors.primary : AppColors.secondary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'Duration: ${exam.startDate.formatToString()} - ${exam.endDate.formatToString()}',
                          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondaryLight),
                        ),
                        if (exam.schedule.isNotEmpty) ...[
                          const Divider(height: AppSpacing.lg),
                          Text(
                            'EXAM TIMETABLE',
                            style: AppTextStyles.labelMedium.copyWith(
                              color: AppColors.primary,
                              letterSpacing: 1.1,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: exam.schedule.length,
                            itemBuilder: (context, sIndex) {
                              final item = exam.schedule[sIndex];

                              return Container(
                                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                                padding: const EdgeInsets.all(AppSpacing.sm),
                                decoration: BoxDecoration(
                                  color: AppColors.backgroundLight.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: AppColors.borderLight),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.subject,
                                            style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            '${item.date.formatToString("MMM dd, yyyy")} | ${item.time}',
                                            style: AppTextStyles.caption.copyWith(color: AppColors.textSecondaryLight),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: AppColors.primary.withOpacity(0.05),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        'Room ${item.room}',
                                        style: AppTextStyles.caption.copyWith(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ] else ...[
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            'Schedule details will be updated soon.',
                            style: AppTextStyles.caption.copyWith(fontStyle: FontStyle.italic),
                          ),
                        ]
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
}
