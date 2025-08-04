import 'package:aibaba_app/components/base_refresh/base_refresh_controller.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../http/api/api.dart';
import '../../../model/video_base_model.dart';
import '../../../model/video_recommend_model.dart';
import 'home_recommend_state.dart';

///推荐页面
class HomeRecommendLogic extends BaseRefreshController
    with GetTickerProviderStateMixin {
  final HomeRecommendState state = HomeRecommendState();
  bool isList = false;
  late var tabController =
      TabController(length: state.tabs.length, vsync: this);
  PagingController<int, VideoDateGroup> pageController =
      PagingController<int, VideoDateGroup>(firstPageKey: 1);
  Map<String, dynamic> bodyParmas = {};

  @override
  void onInit() {
    super.onInit();
    pageController.addPageRequestListener((page) {
      _loadData(isRefresh: true);
    });
  }

  int _pageIndex = 1;

  final _pageSize = 20;
  var nextPageKey = 1;
  bool request = false;
  var isLastPage = false;

  ///1-最新 2-本周最热 3-最多观看 4-推荐

  void _loadData({required bool isRefresh}) async {
    if (request) {
      return;
    }
    request = true;
    if (isRefresh) {
      _pageIndex = 1;
      pageController.refresh();
    }
    final result = await Api.dailyRecommendList(
      page: _pageIndex,
      pageSize: _pageSize,
    );
    if (result!.isNotEmpty) {
      List<VideoDateGroup> list = result;
      for (var group in list) {
        group.videoList.add(VideoBaseModel.ad());
      }
      pageController.appendLastPage(list);
      _pageIndex++;
    } else {
      pageController.appendLastPage([]);
    }
    request = false;
    update();
  }

  @override
  Future<IndicatorResult> onRefresh({bool isRefresh = false}) async {
    pageController.refresh();
    _loadData(isRefresh: true);

    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() {
    _loadData(isRefresh: false);
    return super.onLoad();
  }

  int? classifyId;
  RxString title = "".obs;
}
