import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/notice.dart';
import '../../domain/usecases/get_notices.dart';
import '../../../../core/usecases/usecase.dart';

part 'notice_state.dart';

class NoticeCubit extends Cubit<NoticeState> {
  final GetNotices getNoticesUseCase;

  NoticeCubit({required this.getNoticesUseCase}) : super(NoticeInitial());

  Future<void> fetchNotices() async {
    emit(NoticeLoading());
    final result = await getNoticesUseCase(const NoParams());
    result.fold(
      (failure) => emit(NoticeError(failure.message)),
      (notices) => emit(NoticeLoaded(notices)),
    );
  }
}
