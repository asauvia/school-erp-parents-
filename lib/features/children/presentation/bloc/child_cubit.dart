import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/child.dart';
import '../../domain/usecases/get_children.dart';
import '../../../../core/usecases/usecase.dart';

part 'child_state.dart';

class ChildCubit extends Cubit<ChildState> {
  final GetChildren getChildrenUseCase;

  ChildCubit({required this.getChildrenUseCase}) : super(ChildInitial());

  Future<void> loadChildren() async {
    emit(ChildLoading());
    final result = await getChildrenUseCase(const NoParams());
    result.fold(
      (failure) => emit(ChildError(failure.message)),
      (children) {
        if (children.isNotEmpty) {
          emit(ChildLoaded(children: children, selectedChild: children.first));
        } else {
          emit(const ChildError('No children found associated with this account.'));
        }
      },
    );
  }

  void selectChild(Child child) {
    final currentState = state;
    if (currentState is ChildLoaded) {
      emit(ChildLoaded(children: currentState.children, selectedChild: child));
    }
  }
}
