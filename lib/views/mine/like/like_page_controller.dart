import 'package:aibaba_app/http/api/api.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../model/comics/comics_book.dart';
import '../../../model/community/community_model.dart';
import '../../../model/game/game_cell_model.dart';
import '../../../model/novel/novel_list.dart';
import '../../../model/portray/portray_cell_model.dart';
import '../../../model/video_base_model.dart';

class LikePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;
  List<(String, int)> tabs = [
    ('视频', 1),
    ('抖阴', 2),
    ('帖子', 3),
    ('涩色黄游', 4),
    ('激情H漫', 5),
    ('极品写真', 6),
    ('幻想黄文', 7),
  ];
  final Map<int, PagingController<int, dynamic>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
    4: PagingController(firstPageKey: 1),
    5: PagingController(firstPageKey: 1),
    6: PagingController(firstPageKey: 1),
    7: PagingController(firstPageKey: 1),
  };
  Map<int, int> pageIndex = {
    1: 1,
    2: 1,
    3: 1,
    4: 1,
    5: 1,
    6: 1,
    7: 1,
  };

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getHttpData({required bool isRefresh, required int tabIndex}) {
    if (isRefresh) {
      pageIndex[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }
    var complete;
    if (tabIndex == 1 || tabIndex == 2) {
      complete = VideoBaseModel.fromJson; // "视频" 和 "抖阴"
    }
    if (tabIndex == 3) {
      complete = CommunityModel.fromJson; // "帖子"
    }
    if (tabIndex == 4) {
      complete = GameCellModel.fromJson; //  "涩色黄游"
    }
    if (tabIndex == 5) {
      complete = ComicsBookModel.fromJson; // "激情H漫"
    }
    if (tabIndex == 6) {
      complete = PortrayCellModel.fromJson; // "极品写真"
    }
    if (tabIndex == 7) {
      complete = NovelList.fromJson; // "幻想黄文"
    }
    Api.getMyLikes(
      interfaceType: tabIndex,
      page: pageIndex[tabIndex]!,
      videoMark: tabIndex == 1 || tabIndex == 2 ? tabIndex : 0,
      complete: complete,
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
