import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/calendar_event.dart';
import '../../domain/usecases/get_calendar_events.dart';
import '../../../../core/usecases/usecase.dart';

part 'calendar_state.dart';

class CalendarCubit extends Cubit<CalendarState> {
  final GetCalendarEvents getCalendarEventsUseCase;

  CalendarCubit({required this.getCalendarEventsUseCase}) : super(CalendarInitial());

  Future<void> fetchCalendarEvents() async {
    emit(CalendarLoading());
    final result = await getCalendarEventsUseCase(const NoParams());
    result.fold(
      (failure) => emit(CalendarError(failure.message)),
      (events) => emit(CalendarLoaded(events)),
    );
  }
}
