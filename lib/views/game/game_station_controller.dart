import 'package:aibaba_app/model/comics/comics_classify.dart';
import 'package:aibaba_app/model/comics/novel_category.dart';
import 'package:aibaba_app/model/game/game_cell_model.dart';
import 'package:aibaba_app/model/game/game_type_model.dart';
import 'package:aibaba_app/model/novel/novel_list.dart';
import 'package:aibaba_app/model/novel/novel_station.dart';
import 'package:aibaba_app/model/station_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:logger/logger.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/comics/comic_catagory.dart';
import 'package:aibaba_app/model/comics/comics_stations.dart';
import 'package:aibaba_app/utils/logger.dart';
import 'package:tuple/tuple.dart';
import '../../../model/comics/comics_book.dart';

class GameStationController extends GetxController
    with GetTickerProviderStateMixin {
  final EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;

  // 新增 tag 参数
  final String tag;

  // 新增 category 参数
  final GameTypeModel category;

  RxList<StationModel> categoryStation = <StationModel>[].obs;
  var novelCategoryByClassMarkMap = Map<String, List<GameCellModel>>();


  // 修改构造函数，新增 category 参数，并通过 category.categoryName 初始化 tag
  GameStationController({required this.category})
      : tag = category.gameCollectionName!;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getClassDataAndStationData();
  }

  void getClassDataAndStationData() async {
    var gameCategoryByClassMark = await Api.getGameCategoryByClassMark();
    // 1、根据 novelCategoryByClassMark 分别请求findList，2、将结果复制到map集合中
    for (var category in gameCategoryByClassMark) {
      novelCategoryByClassMarkMap[category.stationName!] =
          await Api.getHotGameStation(
              orderType: 1,
              page: 1,
              stationId: category.stationId ?? 0,
              pageSize: 6
          );
    }
    categoryStation.value = gameCategoryByClassMark;
  }



  /// 获取指定 tab 页数据
  // void getHttpData({required int tabIndex, bool isRefresh = false}) {
  //   if (isRefresh) {
  //     pageIndexMap[tabIndex] = 1;
  //     pagingControllers[tabIndex]!.refresh();
  //   }
  //   Api.getHotComics(
  //       orderType: tabIndex,
  //       page: pageIndexMap[tabIndex]!,
  //       categoryId: category.categoryId ?? 0)
  //       .then((response) {
  //     if (response.isNotEmpty) {
  //       pagingControllers[tabIndex]!
  //           .appendPage(response, pageIndexMap[tabIndex]!);
  //       pageIndexMap[tabIndex] = pageIndexMap[tabIndex]! + 1;
  //     } else {
  //       pagingControllers[tabIndex]!.appendLastPage([]);
  //     }
  //   });
  // }
}
