import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import '../core/theme/app_theme.dart';
import 'router/app_router.dart';
import 'di/dependency_injection.dart';
import '../features/auth/presentation/bloc/auth_cubit.dart';
import '../features/children/presentation/bloc/child_cubit.dart';
import '../features/notifications/presentation/bloc/notification_cubit.dart';
import '../features/settings/presentation/bloc/theme_cubit.dart';

// Feature Cubits for global actions
import '../features/attendance/presentation/bloc/attendance_cubit.dart';
import '../features/homework/presentation/bloc/homework_cubit.dart';
import '../features/exams/presentation/bloc/exam_cubit.dart';
import '../features/marks/presentation/bloc/marks_cubit.dart';
import '../features/fees/presentation/bloc/fee_cubit.dart';
import '../features/payments/presentation/bloc/payment_cubit.dart';
import '../features/notices/presentation/bloc/notice_cubit.dart';
import '../features/leave/presentation/bloc/leave_cubit.dart';
import '../features/profile/presentation/bloc/profile_cubit.dart';

class ParentApp extends StatelessWidget {
  const ParentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>()),
        BlocProvider<ChildCubit>(create: (_) => sl<ChildCubit>()),
        BlocProvider<NotificationCubit>(create: (_) => sl<NotificationCubit>()),
        BlocProvider<ThemeCubit>(create: (_) => sl<ThemeCubit>()),
        BlocProvider<AttendanceCubit>(create: (_) => sl<AttendanceCubit>()),
        BlocProvider<HomeworkCubit>(create: (_) => sl<HomeworkCubit>()),
        BlocProvider<ExamCubit>(create: (_) => sl<ExamCubit>()),
        BlocProvider<MarksCubit>(create: (_) => sl<MarksCubit>()),
        BlocProvider<FeeCubit>(create: (_) => sl<FeeCubit>()),
        BlocProvider<PaymentCubit>(create: (_) => sl<PaymentCubit>()),
        BlocProvider<NoticeCubit>(create: (_) => sl<NoticeCubit>()),
        BlocProvider<LeaveCubit>(create: (_) => sl<LeaveCubit>()),
        BlocProvider<ProfileCubit>(create: (_) => sl<ProfileCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return Sizer(
            builder: (context, orientation, screenType) {
              return MaterialApp.router(
                title: 'School ERP Parent',
                debugShowCheckedModeBanner: false,
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: themeMode,
                routerConfig: appRouter,
              );
            },
          );
        },
      ),
    );
  }
}
