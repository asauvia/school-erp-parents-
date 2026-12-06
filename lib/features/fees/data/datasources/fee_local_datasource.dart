import '../../../../data/dummy/dummy_fees.dart';
import '../../../../data/common/data_constants.dart';
import '../models/fee_model.dart';

abstract class FeeLocalDataSource {
  Future<List<FeeModel>> getFees(String childId);
  Future<void> updateFeeStatus(String childId, String feeId, String status);
}

class FeeLocalDataSourceImpl implements FeeLocalDataSource {
  @override
  Future<List<FeeModel>> getFees(String childId) async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    final list = dummyFeesMap[childId] ?? [];
    return list.map((json) => FeeModel.fromJson(json)).toList();
  }

  @override
  Future<void> updateFeeStatus(String childId, String feeId, String status) async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    final list = dummyFeesMap[childId];
    if (list != null) {
      final fee = list.firstWhere((item) => item['id'] == feeId);
      fee['status'] = status;
    }
  }
}
