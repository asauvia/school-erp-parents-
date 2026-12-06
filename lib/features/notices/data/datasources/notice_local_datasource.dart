import '../../../../data/dummy/dummy_notices.dart';
import '../../../../data/common/data_constants.dart';
import '../models/notice_model.dart';

abstract class NoticeLocalDataSource {
  Future<List<NoticeModel>> getNotices();
}

class NoticeLocalDataSourceImpl implements NoticeLocalDataSource {
  @override
  Future<List<NoticeModel>> getNotices() async {
    await Future.delayed(const Duration(milliseconds: DataConstants.mockLatencyMs));
    return dummyNoticesList.map((json) => NoticeModel.fromJson(json)).toList();
  }
}
