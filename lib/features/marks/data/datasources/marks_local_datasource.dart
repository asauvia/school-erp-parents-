import '../../../../data/dummy/dummy_marks.dart';
import '../../../../data/common/data_constants.dart';
import '../models/mark_model.dart';

abstract class MarksLocalDataSource {
  Future<List<ExamResultReportModel>> getMarks(String childId);
}

class MarksLocalDataSourceImpl implements MarksLocalDataSource {
  @override
  Future<List<ExamResultReportModel>> getMarks(String childId) async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    final list = dummyMarksMap[childId] ?? [];
    return list.map((json) => ExamResultReportModel.fromJson(json)).toList();
  }
}
