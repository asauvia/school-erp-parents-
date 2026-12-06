import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Core Imports
import '../../core/network/api_client.dart';
import '../../core/network/network_info.dart';
import '../../core/storage/local_storage.dart';
import '../../core/storage/secure_storage.dart';

// Feature Imports
// Auth
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_current_user.dart';
import '../../features/auth/domain/usecases/login.dart';
import '../../features/auth/domain/usecases/logout.dart';
import '../../features/auth/presentation/bloc/auth_cubit.dart';

// Children
import '../../features/children/data/datasources/child_local_datasource.dart';
import '../../features/children/data/repositories/child_repository_impl.dart';
import '../../features/children/domain/repositories/child_repository.dart';
import '../../features/children/domain/usecases/get_children.dart';
import '../../features/children/presentation/bloc/child_cubit.dart';

// Attendance
import '../../features/attendance/data/datasources/attendance_local_datasource.dart';
import '../../features/attendance/data/repositories/attendance_repository_impl.dart';
import '../../features/attendance/domain/repositories/attendance_repository.dart';
import '../../features/attendance/domain/usecases/get_attendance.dart';
import '../../features/attendance/presentation/bloc/attendance_cubit.dart';

// Homework
import '../../features/homework/data/datasources/homework_local_datasource.dart';
import '../../features/homework/data/repositories/homework_repository_impl.dart';
import '../../features/homework/domain/repositories/homework_repository.dart';
import '../../features/homework/domain/usecases/get_homework.dart';
import '../../features/homework/presentation/bloc/homework_cubit.dart';

// Exams
import '../../features/exams/data/datasources/exam_local_datasource.dart';
import '../../features/exams/data/repositories/exam_repository_impl.dart';
import '../../features/exams/domain/repositories/exam_repository.dart';
import '../../features/exams/domain/usecases/get_exams.dart';
import '../../features/exams/presentation/bloc/exam_cubit.dart';

// Marks
import '../../features/marks/data/datasources/marks_local_datasource.dart';
import '../../features/marks/data/repositories/marks_repository_impl.dart';
import '../../features/marks/domain/repositories/marks_repository.dart';
import '../../features/marks/domain/usecases/get_marks.dart';
import '../../features/marks/presentation/bloc/marks_cubit.dart';

// Fees
import '../../features/fees/data/datasources/fee_local_datasource.dart';
import '../../features/fees/data/repositories/fee_repository_impl.dart';
import '../../features/fees/domain/repositories/fee_repository.dart';
import '../../features/fees/domain/usecases/get_fees.dart';
import '../../features/fees/presentation/bloc/fee_cubit.dart';

// Payments
import '../../features/payments/data/datasources/payment_local_datasource.dart';
import '../../features/payments/data/repositories/payment_repository_impl.dart';
import '../../features/payments/domain/repositories/payment_repository.dart';
import '../../features/payments/domain/usecases/get_payments.dart';
import '../../features/payments/domain/usecases/make_payment.dart';
import '../../features/payments/presentation/bloc/payment_cubit.dart';

// Notices
import '../../features/notices/data/datasources/notice_local_datasource.dart';
import '../../features/notices/data/repositories/notice_repository_impl.dart';
import '../../features/notices/domain/repositories/notice_repository.dart';
import '../../features/notices/domain/usecases/get_notices.dart';
import '../../features/notices/presentation/bloc/notice_cubit.dart';

// Notifications
import '../../features/notifications/data/datasources/notification_local_datasource.dart';
import '../../features/notifications/data/repositories/notification_repository_impl.dart';
import '../../features/notifications/domain/repositories/notification_repository.dart';
import '../../features/notifications/domain/usecases/get_notifications.dart';
import '../../features/notifications/domain/usecases/mark_notification_as_read.dart';
import '../../features/notifications/presentation/bloc/notification_cubit.dart';

// Calendar
import '../../features/calendar/data/datasources/calendar_local_datasource.dart';
import '../../features/calendar/data/repositories/calendar_repository_impl.dart';
import '../../features/calendar/domain/repositories/calendar_repository.dart';
import '../../features/calendar/domain/usecases/get_calendar_events.dart';
import '../../features/calendar/presentation/bloc/calendar_cubit.dart';

// Leave
import '../../features/leave/data/datasources/leave_local_datasource.dart';
import '../../features/leave/data/repositories/leave_repository_impl.dart';
import '../../features/leave/domain/repositories/leave_repository.dart';
import '../../features/leave/domain/usecases/get_leave_requests.dart';
import '../../features/leave/domain/usecases/submit_leave.dart';
import '../../features/leave/presentation/bloc/leave_cubit.dart';

// Profile & Settings
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/repositories/profile_repository.dart';
import '../../features/profile/domain/usecases/update_profile.dart';
import '../../features/profile/presentation/bloc/profile_cubit.dart';
import '../../features/settings/presentation/bloc/theme_cubit.dart';

final sl = GetIt.instance;

class DependencyInjection {
  static Future<void> initialize() async {
    // ----------------------------------------------------
    // External Dependencies
    // ----------------------------------------------------
    final sharedPrefs = await SharedPreferences.getInstance();
    sl.registerLazySingleton<SharedPreferences>(() => sharedPrefs);
    sl.registerLazySingleton<FlutterSecureStorage>(() => const FlutterSecureStorage());
    sl.registerLazySingleton<Dio>(() => Dio());

    // ----------------------------------------------------
    // Core Services
    // ----------------------------------------------------
    sl.registerLazySingleton<LocalStorage>(() => LocalStorageImpl(sl()));
    sl.registerLazySingleton<SecureStorage>(() => SecureStorageImpl(sl()));
    sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());
    sl.registerLazySingleton<ApiClient>(() => ApiClient(dio: sl(), secureStorage: sl()));

    // ----------------------------------------------------
    // Data Sources
    // ----------------------------------------------------
    sl.registerLazySingleton<AuthLocalDataSource>(() => AuthLocalDataSourceImpl(localStorage: sl(), secureStorage: sl()));
    sl.registerLazySingleton<AuthRemoteDataSource>(() => DummyAuthRemoteDataSourceImpl());
    sl.registerLazySingleton<ChildLocalDataSource>(() => ChildLocalDataSourceImpl());
    sl.registerLazySingleton<AttendanceLocalDataSource>(() => AttendanceLocalDataSourceImpl());
    sl.registerLazySingleton<HomeworkLocalDataSource>(() => HomeworkLocalDataSourceImpl());
    sl.registerLazySingleton<ExamLocalDataSource>(() => ExamLocalDataSourceImpl());
    sl.registerLazySingleton<MarksLocalDataSource>(() => MarksLocalDataSourceImpl());
    sl.registerLazySingleton<FeeLocalDataSource>(() => FeeLocalDataSourceImpl());
    sl.registerLazySingleton<PaymentLocalDataSource>(() => PaymentLocalDataSourceImpl());
    sl.registerLazySingleton<NoticeLocalDataSource>(() => NoticeLocalDataSourceImpl());
    sl.registerLazySingleton<NotificationLocalDataSource>(() => NotificationLocalDataSourceImpl());
    sl.registerLazySingleton<CalendarLocalDataSource>(() => CalendarLocalDataSourceImpl());
    sl.registerLazySingleton<LeaveLocalDataSource>(() => LeaveLocalDataSourceImpl());

    // ----------------------------------------------------
    // Repositories
    // ----------------------------------------------------
    sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(remoteDataSource: sl(), localDataSource: sl(), networkInfo: sl()));
    sl.registerLazySingleton<ChildRepository>(() => ChildRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<AttendanceRepository>(() => AttendanceRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<HomeworkRepository>(() => HomeworkRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<ExamRepository>(() => ExamRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<MarksRepository>(() => MarksRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<FeeRepository>(() => FeeRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<PaymentRepository>(() => PaymentRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<NoticeRepository>(() => NoticeRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<NotificationRepository>(() => NotificationRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<CalendarRepository>(() => CalendarRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<LeaveRepository>(() => LeaveRepositoryImpl(localDataSource: sl()));
    sl.registerLazySingleton<ProfileRepository>(() => ProfileRepositoryImpl(localStorage: sl()));

    // ----------------------------------------------------
    // Use Cases
    // ----------------------------------------------------
    sl.registerLazySingleton(() => Login(sl()));
    sl.registerLazySingleton(() => Logout(sl()));
    sl.registerLazySingleton(() => GetCurrentUser(sl()));
    sl.registerLazySingleton(() => GetChildren(sl()));
    sl.registerLazySingleton(() => GetAttendance(sl()));
    sl.registerLazySingleton(() => GetHomework(sl()));
    sl.registerLazySingleton(() => GetExams(sl()));
    sl.registerLazySingleton(() => GetMarks(sl()));
    sl.registerLazySingleton(() => GetFees(sl()));
    sl.registerLazySingleton(() => GetPayments(sl()));
    sl.registerLazySingleton(() => MakePayment(sl()));
    sl.registerLazySingleton(() => GetNotices(sl()));
    sl.registerLazySingleton(() => GetNotifications(sl()));
    sl.registerLazySingleton(() => MarkNotificationAsRead(sl()));
    sl.registerLazySingleton(() => GetCalendarEvents(sl()));
    sl.registerLazySingleton(() => GetLeaveRequests(sl()));
    sl.registerLazySingleton(() => SubmitLeave(sl()));
    sl.registerLazySingleton(() => UpdateProfile(sl()));

    // ----------------------------------------------------
    // Cubits & State Managers (Registered as Factory to avoid state leakage)
    // ----------------------------------------------------
    sl.registerFactory(() => AuthCubit(loginUseCase: sl(), logoutUseCase: sl(), getCurrentUserUseCase: sl()));
    sl.registerFactory(() => ChildCubit(getChildrenUseCase: sl()));
    sl.registerFactory(() => AttendanceCubit(getAttendanceUseCase: sl()));
    sl.registerFactory(() => HomeworkCubit(getHomeworkUseCase: sl()));
    sl.registerFactory(() => ExamCubit(getExamsUseCase: sl()));
    sl.registerFactory(() => MarksCubit(getMarksUseCase: sl()));
    sl.registerFactory(() => FeeCubit(getFeesUseCase: sl()));
    sl.registerFactory(() => PaymentCubit(getPaymentsUseCase: sl(), makePaymentUseCase: sl()));
    sl.registerFactory(() => NoticeCubit(getNoticesUseCase: sl()));
    sl.registerFactory(() => NotificationCubit(getNotificationsUseCase: sl(), markNotificationAsReadUseCase: sl()));
    sl.registerFactory(() => CalendarCubit(getCalendarEventsUseCase: sl()));
    sl.registerFactory(() => LeaveCubit(getLeaveRequestsUseCase: sl(), submitLeaveUseCase: sl()));
    sl.registerFactory(() => ProfileCubit(updateProfileUseCase: sl()));
    sl.registerFactory(() => ThemeCubit(localStorage: sl()));
  }
}
