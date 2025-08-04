import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/community/community_model.dart';
import 'package:aibaba_app/model/video_base_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class HistoryPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;
  List<(String, int)> tabs = [('视频', 2), ('抖阴', 1), ('帖子', 3)];
  final Map<int, PagingController<int, dynamic>> pagingControllers = {
    2: PagingController(firstPageKey: 1),
    1: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
  };
  Map<int, int> pageIndex = {2: 1, 1: 1, 3: 1};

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
    Api.getMyHistoryRecord(
      searchType: tabIndex == 3 ? 2 : 1,
      page: pageIndex[tabIndex]!,
      videoMark: tabIndex == 3 ? 0 : tabIndex,
      complete:
          tabIndex == 3 ? CommunityModel.fromJson : VideoBaseModel.fromJson,
    ).then((response) {
      if (response.isNotEmpty) {
        if (tabIndex == 3) {
          /// 帖子
          pagingControllers[tabIndex]!
              .appendPage(response, pageIndex[tabIndex]!);
          pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
        } else {
          /// 视频和抖阴
          pagingControllers[tabIndex]!
              .appendPage(response, pageIndex[tabIndex]!);
          pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
        }
      } else {
        pagingControllers[tabIndex]!.appendLastPage([]);
      }
    });
  }
}
