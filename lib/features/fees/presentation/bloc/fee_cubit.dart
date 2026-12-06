import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/fee.dart';
import '../../domain/usecases/get_fees.dart';

part 'fee_state.dart';

class FeeCubit extends Cubit<FeeState> {
  final GetFees getFeesUseCase;

  FeeCubit({required this.getFeesUseCase}) : super(FeeInitial());

  Future<void> fetchFees(String childId) async {
    emit(FeeLoading());
    final result = await getFeesUseCase(childId);
    result.fold(
      (failure) => emit(FeeError(failure.message)),
      (fees) => emit(FeeLoaded(fees)),
    );
  }
}
