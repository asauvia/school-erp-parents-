import '../../../../data/dummy/dummy_exams.dart';
import '../../../../data/common/data_constants.dart';
import '../models/exam_model.dart';

abstract class ExamLocalDataSource {
  Future<List<ExamModel>> getExams();
}

class ExamLocalDataSourceImpl implements ExamLocalDataSource {
  @override
  Future<List<ExamModel>> getExams() async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    return dummyExamsList.map((json) => ExamModel.fromJson(json)).toList();
  }
}
