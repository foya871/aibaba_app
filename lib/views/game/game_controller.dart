import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../components/diolog/loading/loading_view.dart';
import '../../http/api/api.dart';
import '../../model/game/game_type_model.dart';
import '../../model/station_model.dart';
import '../../utils/color.dart';

class GameController extends GetxController
    with GetTickerProviderStateMixin {
  TabController? tabController;
  List<GameTypeModel> tabs = RxList<GameTypeModel>.empty(growable: true);

  late StationModel stationModel;

  @override
  void onInit() {
    super.onInit();
    stationModel = Get.arguments["categoryStation"];
  }

  @override
  void onReady() {
    super.onReady();
    getType();
  }

  void getType() async {
    var list = await LoadingView.singleton.wrap(
        color: COLOR.white,
        context: Get.context!,
        asyncFunction: () async {
          return await Api.fetchGameTypeList();
        });

    tabs.addAll(list);

    tabController = TabController(length: tabs.length, vsync: this);
    update();
  }
}
