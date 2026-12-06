import '../../../../data/dummy/dummy_homework.dart';
import '../../../../data/common/data_constants.dart';
import '../models/homework_model.dart';

abstract class HomeworkLocalDataSource {
  Future<List<HomeworkModel>> getHomework(String childId);
}

class HomeworkLocalDataSourceImpl implements HomeworkLocalDataSource {
  @override
  Future<List<HomeworkModel>> getHomework(String childId) async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    final list = dummyHomeworkMap[childId] ?? [];
    return list.map((json) => HomeworkModel.fromJson(json)).toList();
  }
}
