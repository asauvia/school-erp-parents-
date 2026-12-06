import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/attendance_record.dart';
import '../../domain/usecases/get_attendance.dart';

part 'attendance_state.dart';

class AttendanceCubit extends Cubit<AttendanceState> {
  final GetAttendance getAttendanceUseCase;

  AttendanceCubit({required this.getAttendanceUseCase}) : super(AttendanceInitial());

  Future<void> fetchAttendance(String childId) async {
    emit(AttendanceLoading());
    final result = await getAttendanceUseCase(childId);
    result.fold(
      (failure) => emit(AttendanceError(failure.message)),
      (records) => emit(AttendanceLoaded(records)),
    );
  }
}
