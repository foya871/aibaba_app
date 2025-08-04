import 'package:aibaba_app/http/api/api.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:aibaba_app/model/comics/comic_catagory.dart';
import 'package:aibaba_app/utils/logger.dart';
import 'package:aibaba_app/views/comics/comics_page_tab_controller.dart';
import 'package:tuple/tuple.dart';
import '../../../model/comics/comics_book.dart';

class ComicsPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;

  final List<Tuple2<String, int>> tabs = const [
    Tuple2('最新更新', 1),
    Tuple2('最多观看', 2),
    Tuple2('最多收藏', 3),
  ];
  Map<int, PagingController<int, ComicsBookModel>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
  };

  final Map<int, int> pageIndexMap = {
    1: 1,
    2: 1,
    3: 1,
  };
  late ComicCategory category;

  @override
  void onInit() {
    category = Get.arguments["categoryStation"];
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
  }

  /// 获取指定 tab 页数据
  void getHttpData({required int tabIndex, bool isRefresh = false}) {
    if (isRefresh) {
      pageIndexMap[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }
    Api.getHotComicsByStation(orderType: tabIndex, page: pageIndexMap[tabIndex]!, categoryId: category.categoryId?? 1)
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