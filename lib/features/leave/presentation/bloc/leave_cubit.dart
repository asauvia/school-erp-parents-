import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/leave_request.dart';
import '../../domain/usecases/get_leave_requests.dart';
import '../../domain/usecases/submit_leave.dart';

part 'leave_state.dart';

class LeaveCubit extends Cubit<LeaveState> {
  final GetLeaveRequests getLeaveRequestsUseCase;
  final SubmitLeave submitLeaveUseCase;

  LeaveCubit({
    required this.getLeaveRequestsUseCase,
    required this.submitLeaveUseCase,
  }) : super(LeaveInitial());

  Future<void> fetchLeaveRequests(String childId) async {
    emit(LeaveLoading());
    final result = await getLeaveRequestsUseCase(childId);
    result.fold(
      (failure) => emit(LeaveError(failure.message)),
      (requests) => emit(LeaveLoaded(requests)),
    );
  }

  Future<void> requestLeave({
    required String childId,
    required String childName,
    required DateTime startDate,
    required DateTime endDate,
    required String reason,
    required void Function() onSuccess,
  }) async {
    emit(LeaveSubmitting());
    final result = await submitLeaveUseCase(
      SubmitLeaveParams(
        childId: childId,
        childName: childName,
        startDate: startDate,
        endDate: endDate,
        reason: reason,
      ),
    );
    result.fold(
      (failure) => emit(LeaveError(failure.message)),
      (request) {
        emit(LeaveSubmitSuccess(request));
        onSuccess();
        fetchLeaveRequests(childId);
      },
    );
  }
}
