part of 'fee_cubit.dart';

abstract class FeeState extends Equatable {
  const FeeState();

  @override
  List<Object?> get props => [];
}

class FeeInitial extends FeeState {}

class FeeLoading extends FeeState {}

class FeeLoaded extends FeeState {
  final List<Fee> fees;

  const FeeLoaded(this.fees);

  @override
  List<Object?> get props => [fees];
}

class FeeError extends FeeState {
  final String message;

  const FeeError(this.message);

  @override
  List<Object?> get props => [message];
}
