import '../../../../data/dummy/dummy_calendar.dart';
import '../../../../data/common/data_constants.dart';
import '../models/calendar_event_model.dart';

abstract class CalendarLocalDataSource {
  Future<List<CalendarEventModel>> getCalendarEvents();
}

class CalendarLocalDataSourceImpl implements CalendarLocalDataSource {
  @override
  Future<List<CalendarEventModel>> getCalendarEvents() async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    return dummyCalendarEventsList.map((json) => CalendarEventModel.fromJson(json)).toList();
  }
}
