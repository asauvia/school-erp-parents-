import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/error/error_mapper.dart';
import '../../domain/entities/calendar_event.dart';
import '../../domain/repositories/calendar_repository.dart';
import '../datasources/calendar_local_datasource.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  final CalendarLocalDataSource localDataSource;

  CalendarRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<CalendarEvent>>> getCalendarEvents() async {
    try {
      final list = await localDataSource.getCalendarEvents();
      return Right(list);
    } catch (error) {
      return Left(ErrorMapper.mapToFailure(error));
    }
  }
}
