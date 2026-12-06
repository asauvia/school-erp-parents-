part of 'marks_cubit.dart';

abstract class MarksState extends Equatable {
  const MarksState();

  @override
  List<Object?> get props => [];
}

class MarksInitial extends MarksState {}

class MarksLoading extends MarksState {}

class MarksLoaded extends MarksState {
  final List<ExamResultReport> reports;

  const MarksLoaded(this.reports);

  @override
  List<Object?> get props => [reports];
}

class MarksError extends MarksState {
  final String message;

  const MarksError(this.message);

  @override
  List<Object?> get props => [message];
}
