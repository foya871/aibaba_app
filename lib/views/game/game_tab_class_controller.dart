import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/comics/comic_catagory.dart';
import 'package:aibaba_app/model/comics/comics_classify.dart';
import 'package:aibaba_app/model/comics/comics_stations.dart';
import 'package:aibaba_app/model/comics/novel_category.dart';
import 'package:aibaba_app/model/game/game_cell_model.dart';
import 'package:aibaba_app/model/game/game_type_model.dart';
import 'package:aibaba_app/model/novel/novel_list.dart';
import 'package:aibaba_app/views/game/game_cell.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:logger/logger.dart';
import 'package:tuple/tuple.dart';
import '../../../model/comics/comics_book.dart';

class GameTabClassController extends GetxController
    with GetTickerProviderStateMixin {
  final EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;

  final List<Tuple2<String, int>> tabs = const [
    Tuple2('热门', 1),
    Tuple2('最新', 2),
    Tuple2('点赞', 3),
    Tuple2('随机', 4),
  ];
  Map<int, PagingController<int, GameCellModel>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
    4: PagingController(firstPageKey: 1), // 新增的Tab对应的PagingController
  };

  final Map<int, int> pageIndexMap = {
    1: 1,
    2: 1,
    3: 1,
    4: 1, // 新增的Tab对应的页面索引
  };

  // 新增 tag 参数
  final String tag;

  // 新增 category 参数
  final GameTypeModel category;

  // 修改构造函数，新增 category 参数，并通过 category.categoryName 初始化 tag
  GameTabClassController({required this.category})
      : tag = category.gameCollectionName ?? '';

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        final tabIndex = tabs[tabController.index].item2;
        getHttpData(tabIndex: tabIndex, isRefresh: false);
      }
    });
  }

  @override
  void onReady() {
    super.onReady();
    // 加载初始数据
    getHttpData(tabIndex: tabs[tabController.index].item2, isRefresh: true);
  }

  /// 获取指定 tab 页数据
  void getHttpData({required int tabIndex, bool isRefresh = false}) {
    if (isRefresh) {
      pageIndexMap[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }
    Api.getHotGameByCategory(
        orderType: tabIndex,
        page: pageIndexMap[tabIndex]!,
        gameCollectionId: category.gameCollectionId ?? 0)
        .then((response) {
      if (response.isNotEmpty) {
        pagingControllers[tabIndex]!
            .appendPage(response, pageIndexMap[tabIndex]!);
        pageIndexMap[tabIndex] = pageIndexMap[tabIndex]! + 1;
      } else {
        pagingControllers[tabIndex]!.appendLastPage([]);
      }
    });
  }
}