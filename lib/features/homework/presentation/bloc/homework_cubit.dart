import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/homework.dart';
import '../../domain/usecases/get_homework.dart';

part 'homework_state.dart';

class HomeworkCubit extends Cubit<HomeworkState> {
  final GetHomework getHomeworkUseCase;

  HomeworkCubit({required this.getHomeworkUseCase}) : super(HomeworkInitial());

  Future<void> fetchHomework(String childId) async {
    emit(HomeworkLoading());
    final result = await getHomeworkUseCase(childId);
    result.fold(
      (failure) => emit(HomeworkError(failure.message)),
      (homeworkList) => emit(HomeworkLoaded(homeworkList)),
    );
  }
}
