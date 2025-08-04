import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../../http/api/api.dart';
import '../../../utils/m3u8_download/m3u8_download_record.dart';

class DownloadPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;
  List<(String, int)> tabs = [('视频', 1), ('抖阴', 2)];
  final Map<int, PagingController<int, M3u8DownloadRecord>> pagingControllers =
      {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
  };
  Map<int, int> pageIndex = {1: 1, 2: 1};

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
    final records = M3u8DownloadManager().getAllRecords<M3u8DownloadRecord>();
    if (records.isNotEmpty) {
      List<M3u8DownloadRecord> video =
          records.where((record) => record.videoMark == tabIndex).toList();
      pagingControllers[tabIndex]!.appendPage(video, pageIndex[tabIndex]!);
      pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
    } else {
      pagingControllers[tabIndex]!.appendLastPage([]);
    }
  }
}
