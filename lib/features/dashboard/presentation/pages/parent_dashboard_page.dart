import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../auth/presentation/bloc/auth_cubit.dart';
import '../../../children/presentation/bloc/child_cubit.dart';
import '../../../notifications/presentation/bloc/notification_cubit.dart';
import '../widgets/parent_header.dart';
import '../widgets/child_selector.dart';
import '../widgets/summary_cards.dart';

class ParentDashboardPage extends StatefulWidget {
  const ParentDashboardPage({super.key});

  @override
  State<ParentDashboardPage> createState() => _ParentDashboardPageState();
}

class _ParentDashboardPageState extends State<ParentDashboardPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChildCubit>().loadChildren();
      context.read<NotificationCubit>().fetchNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is Unauthenticated) {
              context.go(RoutePaths.login);
            }
          },
          child: BlocBuilder<ChildCubit, ChildState>(
            builder: (context, state) {
              if (state is ChildLoading || state is ChildInitial) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is ChildError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline_rounded, size: 64, color: AppColors.error),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          state.message,
                          style: AppTextStyles.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        ElevatedButton(
                          onPressed: () => context.read<ChildCubit>().loadChildren(),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                );
              }

              if (state is ChildLoaded) {
                final child = state.selectedChild;
                final screenWidth = MediaQuery.of(context).size.width;
                final isWideDesktop = screenWidth >= 1150;
                final isDesktop = screenWidth >= 900;
                final crossAxisCount = isWideDesktop ? 4 : 2;

                return RefreshIndicator(
                  onRefresh: () async {
                    await context.read<ChildCubit>().loadChildren();
                    await context.read<NotificationCubit>().fetchNotifications();
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // App Branding Header
                        const ParentHeader(),

                        // Horizontal child list
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                          child: ChildSelector(),
                        ),

                        // Summary metrics (3-column row on wide desktop, stacked on narrower screens)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                          child: isWideDesktop
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(child: AttendanceSummaryCard(child: child)),
                                    const SizedBox(width: AppSpacing.md),
                                    Expanded(child: HomeworkSummaryCard(child: child)),
                                    const SizedBox(width: AppSpacing.md),
                                    Expanded(child: FeeSummaryCard(child: child)),
                                  ],
                                )
                              : Column(
                                  children: [
                                    AttendanceSummaryCard(child: child),
                                    const SizedBox(height: AppSpacing.xs),
                                    HomeworkSummaryCard(child: child),
                                    const SizedBox(height: AppSpacing.xs),
                                    FeeSummaryCard(child: child),
                                  ],
                                ),
                        ),
                        const SizedBox(height: AppSpacing.lg),

                        // Quick features actions grid
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                          child: GridView(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossAxisCount,
                              crossAxisSpacing: AppSpacing.md,
                              mainAxisSpacing: AppSpacing.md,
                              mainAxisExtent: isDesktop ? 120 : null,
                              childAspectRatio: isDesktop ? 1.5 : 1.4,
                            ),
                            children: [
                              _buildQuickAction(
                                context,
                                icon: Icons.calendar_month_rounded,
                                title: 'Exams & Timetable',
                                color: AppColors.primary,
                                onTap: () => context.push(RoutePaths.exams),
                              ),
                              _buildQuickAction(
                                context,
                                icon: Icons.star_rounded,
                                title: 'Report Cards',
                                color: Colors.purple,
                                onTap: () => context.push(RoutePaths.marks),
                              ),
                              _buildQuickAction(
                                context,
                                icon: Icons.sick_outlined,
                                title: 'Apply Leave',
                                color: Colors.orange,
                                onTap: () => context.push(RoutePaths.leave),
                              ),
                              _buildQuickAction(
                                context,
                                icon: Icons.person_outline_rounded,
                                title: 'My Profile',
                                color: Colors.teal,
                                onTap: () => context.push(RoutePaths.profile),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                      ],
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () => context.push(RoutePaths.chatbot),
        child: const Icon(Icons.support_agent_rounded, size: 28),
      ),
    );
  }

  Widget _buildQuickAction(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required void Function() onTap,
  }) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.xs),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              Text(
                title,
                style: AppTextStyles.labelLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
