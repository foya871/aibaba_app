part of 'api.dart';

extension ApiBusinessMsg on _Api {
  ///获取我的-消息-系统通知列表
  Future<List<SystemNoticeModel>> fetchSystemNoticeList({
    int? page,
    int? pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<SystemNoticeModel>(
        url: 'information/sys/notice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SystemNoticeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取通知数量
  Future<NoticeNumModel?> getNoticeNum() async {
    try {
      final resp = await httpInstance.get<NoticeNumModel>(
        url: 'information/msgNoticeNum',
        complete: NoticeNumModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
