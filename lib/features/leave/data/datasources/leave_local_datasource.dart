import 'dart:math';
import '../../../../data/dummy/dummy_leaves.dart';
import '../../../../data/common/data_constants.dart';
import '../models/leave_request_model.dart';

abstract class LeaveLocalDataSource {
  Future<List<LeaveRequestModel>> getLeaveRequests(String childId);
  Future<LeaveRequestModel> submitLeave(
    String childId,
    String childName,
    DateTime startDate,
    DateTime endDate,
    String reason,
  );
}

class LeaveLocalDataSourceImpl implements LeaveLocalDataSource {
  @override
  Future<List<LeaveRequestModel>> getLeaveRequests(String childId) async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    final list = dummyLeavesList.where((item) => item['childId'] == childId).toList();
    return list.map((json) => LeaveRequestModel.fromJson(json)).toList();
  }

  @override
  Future<LeaveRequestModel> submitLeave(
    String childId,
    String childName,
    DateTime startDate,
    DateTime endDate,
    String reason,
  ) async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));

    final leaveMap = {
      'id': 'leave_${Random().nextInt(9000) + 1000}',
      'childId': childId,
      'childName': childName,
      'startDate': startDate.toIso8601String().substring(0, 10),
      'endDate': endDate.toIso8601String().substring(0, 10),
      'reason': reason,
      'status': 'Pending',
      'appliedDate': DateTime.now().toIso8601String().substring(0, 10),
    };

    dummyLeavesList.insert(0, leaveMap);
    return LeaveRequestModel.fromJson(leaveMap);
  }
}
