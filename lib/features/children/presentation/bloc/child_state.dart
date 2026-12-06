part of 'child_cubit.dart';

abstract class ChildState extends Equatable {
  const ChildState();

  @override
  List<Object?> get props => [];
}

class ChildInitial extends ChildState {}

class ChildLoading extends ChildState {}

class ChildLoaded extends ChildState {
  final List<Child> children;
  final Child selectedChild;

  const ChildLoaded({required this.children, required this.selectedChild});

  @override
  List<Object?> get props => [children, selectedChild];
}

class ChildError extends ChildState {
  final String message;

  const ChildError(this.message);

  @override
  List<Object?> get props => [message];
}
