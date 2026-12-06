import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/extensions/date_extensions.dart';
import '../../../children/presentation/bloc/child_cubit.dart';
import '../../domain/entities/homework.dart';
import '../bloc/homework_cubit.dart';

class HomeworkPage extends StatefulWidget {
  const HomeworkPage({super.key});

  @override
  State<HomeworkPage> createState() => _HomeworkPageState();
}

class _HomeworkPageState extends State<HomeworkPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final childState = context.read<ChildCubit>().state;
      if (childState is ChildLoaded) {
        context.read<HomeworkCubit>().fetchHomework(childState.selectedChild.id);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Homework & Tasks'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Pending'),
            Tab(text: 'Completed / Graded'),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<ChildCubit, ChildState>(
        builder: (context, childState) {
          if (childState is ChildLoaded) {
            return BlocBuilder<HomeworkCubit, HomeworkState>(
              builder: (context, state) {
                if (state is HomeworkLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is HomeworkError) {
                  return Center(child: Text(state.message));
                }

                if (state is HomeworkLoaded) {
                  final pending = state.homeworkList.where((item) => item.status == 'Pending').toList();
                  final completed = state.homeworkList.where((item) => item.status != 'Pending').toList();

                  return TabBarView(
                    controller: _tabController,
                    children: [
                      _buildHomeworkList(pending),
                      _buildHomeworkList(completed),
                    ],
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

  Widget _buildHomeworkList(List<Homework> list) {
    if (list.isEmpty) {
      return const Center(
        child: Text('No homework assignments found.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final homework = list[index];
        final isCompleted = homework.status != 'Pending';

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        homework.subject,
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (homework.grade != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Grade: ${homework.grade}',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  homework.title,
                  style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  homework.description,
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondaryLight),
                ),
                const Divider(height: AppSpacing.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 16,
                          color: isCompleted ? AppColors.textPlaceholderLight : AppColors.error,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Due: ${homework.dueDate.formatToString()}',
                          style: AppTextStyles.caption.copyWith(
                            color: isCompleted ? AppColors.textPlaceholderLight : AppColors.error,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      homework.status,
                      style: AppTextStyles.caption.copyWith(
                        color: isCompleted ? AppColors.secondary : AppColors.accent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
