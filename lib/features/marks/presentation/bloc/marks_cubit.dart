import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/mark.dart';
import '../../domain/usecases/get_marks.dart';

part 'marks_state.dart';

class MarksCubit extends Cubit<MarksState> {
  final GetMarks getMarksUseCase;

  MarksCubit({required this.getMarksUseCase}) : super(MarksInitial());

  Future<void> fetchMarks(String childId) async {
    emit(MarksLoading());
    final result = await getMarksUseCase(childId);
    result.fold(
      (failure) => emit(MarksError(failure.message)),
      (reports) => emit(MarksLoaded(reports)),
    );
  }
}
