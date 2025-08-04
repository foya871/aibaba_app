import 'package:aibaba_app/model/community/community_model.dart';
import 'package:aibaba_app/model/video_base_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../http/api/api.dart';
import '../../../model/blogger/collection_model.dart';
import '../../../model/game/game_cell_model.dart';

class PurchasePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;

  List<(String, int)> tabs = [
    ('视频', 1),
    ('抖阴', 2),
    ('合集', 3),
    ('帖子', 4),
    ('涩色黄游', 5),
  ];

  final Map<int, PagingController<int, dynamic>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
    4: PagingController(firstPageKey: 1),
    5: PagingController(firstPageKey: 1),
  };
  Map<int, int> pageIndex = {1: 1, 2: 1, 3: 1, 4: 1, 5: 1};

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }

  getHttpData({required bool isRefresh, required int tabIndex}) {
    if (isRefresh) {
      pageIndex[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }
    var complete;
    if (tabIndex == 1 || tabIndex == 2) {
      complete = VideoBaseModel.fromJson;
    }
    if (tabIndex == 3) {
      complete = CollectionModel.fromJson;
    }
    if (tabIndex == 4) {
      complete = CommunityModel.fromJson;
    }
    if (tabIndex == 5) {
      complete = GameCellModel.fromJson;
    }
    Api.getMyPurchase(
      interfaceType: tabIndex,
      page: pageIndex[tabIndex]!,
      videoMark: tabIndex == 1 || tabIndex == 2 ? tabIndex : 0,
      complete: complete, //
    ).then((response) {
      if (response.isNotEmpty) {
        pagingControllers[tabIndex]!.appendPage(response, pageIndex[tabIndex]!);
        pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
      } else {
        pagingControllers[tabIndex]!.appendLastPage([]);
      }
    });
  }
}
