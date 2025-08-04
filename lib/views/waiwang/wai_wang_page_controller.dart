import '../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../http/api/api.dart';
import '../../model/community/community_topic_model.dart';

const _useObs = true;
const _pageSize = 60;

class WaiWangPageController
    extends BaseRefreshSimpleController<CommunityTopicModel> {
  @override
  bool get useObs => _useObs;

  @override
  Future<List<CommunityTopicModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.getWaiWangTopic(page: page, pageSize: _pageSize);
  }

  @override
  bool noMoreChecker(List<CommunityTopicModel> resp) {
    return resp.length < _pageSize;
  }
}
