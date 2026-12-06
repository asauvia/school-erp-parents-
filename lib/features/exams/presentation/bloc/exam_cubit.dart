import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/exam.dart';
import '../../domain/usecases/get_exams.dart';
import '../../../../core/usecases/usecase.dart';

part 'exam_state.dart';

class ExamCubit extends Cubit<ExamState> {
  final GetExams getExamsUseCase;

  ExamCubit({required this.getExamsUseCase}) : super(ExamInitial());

  Future<void> fetchExams() async {
    emit(ExamLoading());
    final result = await getExamsUseCase(const NoParams());
    result.fold(
      (failure) => emit(ExamError(failure.message)),
      (exams) => emit(ExamLoaded(exams)),
    );
  }
}
