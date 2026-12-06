import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/extensions/date_extensions.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../bloc/notice_cubit.dart';

class NoticesPage extends StatefulWidget {
  const NoticesPage({super.key});

  @override
  State<NoticesPage> createState() => _NoticesPageState();
}

class _NoticesPageState extends State<NoticesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NoticeCubit>().fetchNotices();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Announcements'),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<NoticeCubit, NoticeState>(
        builder: (context, state) {
          if (state is NoticeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is NoticeError) {
            return Center(child: Text(state.message));
          }

          if (state is NoticeLoaded) {
            final notices = state.notices;

            if (notices.isEmpty) {
              return const Center(child: Text('No active notices.'));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: notices.length,
              itemBuilder: (context, index) {
                final notice = notices[index];
                final categoryColor = _getCategoryColor(notice.category);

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
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: categoryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                notice.category,
                                style: AppTextStyles.caption.copyWith(
                                  color: categoryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              notice.date.formatToString(),
                              style: AppTextStyles.caption.copyWith(color: AppColors.textPlaceholderLight),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          notice.title,
                          style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          notice.content,
                          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondaryLight),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Posted by: ${notice.author}',
                              style: AppTextStyles.caption.copyWith(color: AppColors.textPlaceholderLight, fontStyle: FontStyle.italic),
                            ),
                            if (notice.attachmentUrl != null)
                              TextButton.icon(
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                icon: const Icon(Icons.attachment_rounded, size: 16),
                                label: const Text('PDF attachment'),
                                onPressed: () {
                                  context.showSnackBar('Opening attachment URL...');
                                },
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

          return const SizedBox.shrink();
        },
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'holiday':
        return AppColors.error;
      case 'event':
        return AppColors.secondary;
      default:
        return AppColors.primary;
    }
  }
}
