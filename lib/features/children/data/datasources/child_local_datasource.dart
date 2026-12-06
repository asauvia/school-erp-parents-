import '../../../../data/dummy/dummy_children.dart';
import '../../../../data/common/data_constants.dart';
import '../models/child_model.dart';

abstract class ChildLocalDataSource {
  Future<List<ChildModel>> getChildren();
}

class ChildLocalDataSourceImpl implements ChildLocalDataSource {
  @override
  Future<List<ChildModel>> getChildren() async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    return dummyChildrenList.map((json) => ChildModel.fromJson(json)).toList();
  }
}
