import 'package:get/get.dart';
import 'package:aibaba_app/model/game/game_cell_model.dart';

import '../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../http/api/api.dart';
import '../../utils/enum.dart';

class GameListController extends BaseRefreshSimpleController<GameCellModel> {
  final _pageSize = 20;
  late final int index;
  late final int id;
  List<GameRuleType> tabs = GameRuleType.values;
  late Rx<GameRuleType> currentTab;

  @override
  bool get useObs => true;

  GameListController(this.index, this.id);

  @override
  Future<List<GameCellModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return getRequestResult(page: page);
  }

  @override
  void onInit() {
    super.onInit();
    currentTab = tabs[0].obs;
  }

  @override
  bool noMoreChecker(List<GameCellModel> resp) {
    return resp.length < _pageSize;
  }

  Future<List<GameCellModel>?> getRequestResult({
    required int page,
  }) async {
    return Api.fetchGameList(
        stationId: id,
        page: page,
        pageSize: _pageSize,
        type: currentTab.value);
  }

  updateType(int index) {
    currentTab.value = tabs[index];
    refreshController.callRefresh();
  }
}
