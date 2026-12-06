import '../../../../data/dummy/dummy_attendance.dart';
import '../../../../data/common/data_constants.dart';
import '../models/attendance_model.dart';

abstract class AttendanceLocalDataSource {
  Future<List<AttendanceModel>> getAttendance(String childId);
}

class AttendanceLocalDataSourceImpl implements AttendanceLocalDataSource {
  @override
  Future<List<AttendanceModel>> getAttendance(String childId) async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    final list = dummyAttendanceMap[childId] ?? [];
    return list.map((json) => AttendanceModel.fromJson(json)).toList();
  }
}
