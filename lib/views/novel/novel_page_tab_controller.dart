import 'package:aibaba_app/model/novel/novel_station.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/comics/novel_category.dart';
import 'package:aibaba_app/model/novel/novel_list.dart';
import 'package:tuple/tuple.dart';
import '../../../model/comics/comics_book.dart';

class NovelTabPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;

  final List<Tuple2<String, int>> tabs = const [
    Tuple2('最新更新', 1),
    Tuple2('最多观看', 2),
    Tuple2('最多收藏', 3),
  ];
  Map<int, PagingController<int, NovelList>> pagingControllers = {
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


  NovelStation novelCategory;

  static const int TYPE_AUDIO = 1;
  static const int TYPE_TEXT = 2;

  // 修改构造函数，新增 tag 参数
  NovelTabPageController(this.novelCategory): this.tag = novelCategory.stationName?? "";

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
  }

  bool get _isAudio => tag == '有声小说';
  int get _fictionType => _isAudio ? 2 : 1;

  /// 获取指定 tab 页数据
  void getHttpData({required int tabIndex, bool isRefresh = false}) {
    if (isRefresh) {
      pageIndexMap[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }
    Api.getHotNovelByCategory(
            orderType: tabIndex,
            page: pageIndexMap[tabIndex]!,
            stationId: novelCategory.stationId?? 0)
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
