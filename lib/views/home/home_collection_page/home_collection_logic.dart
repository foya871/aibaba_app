import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../http/api/api.dart';
import '../../../model/collection/collection_model.dart';
import '../../../model/video_base_model.dart';
import '../../../utils/enum.dart';

import 'package:aibaba_app/components/base_refresh/base_refresh_controller.dart';

import 'home_collection_state.dart';

///合集列表
class HomeCollectionLogic extends BaseRefreshController
    with GetTickerProviderStateMixin {
  final HomeCollectionState state = HomeCollectionState();
  bool isList = false;
  late var tabController =
      TabController(length: state.tabs.length, vsync: this);
  PagingController<int, CollectionItem> pageController =
      PagingController<int, CollectionItem>(firstPageKey: 1);
  PagingController<int, CollectionItem> pageRecommendDataController =
      PagingController<int, CollectionItem>(firstPageKey: 1);
  Map<String, dynamic> bodyParmas = {};
  var adIndex =
      adHelper.getInsertIntervalWeight(AdApiType.ONE_COLUMN_WATERFALL_VERTICAL);

  @override
  void onInit() {
    super.onInit();
    pageController.addPageRequestListener((page) {
      _loadData(isRefresh: true, tagTitle: title.value);
    });
    _loadRecommendData(tagTitle: title.value);
  }

  int _pageIndex = 1;
  var nextPageKey = 1;
  bool request = false;

  ///1-最新 2-本周最热 3-最多观看 4-推荐
  var _sorType = 1;
  var isLastPage = false;

  void _loadRecommendData({
    required String tagTitle,
  }) async {
    final result = await Api.bloggerCollection(
        page: _pageIndex, pageSize: 30, sortType: _sorType, isRecommend: true);
    pageRecommendDataController.appendLastPage(result);
    update();
  }

  void _loadData({
    required bool isRefresh,
    required String tagTitle,
  }) async {
    if (isRefresh) {
      _pageIndex = 1;
      pageController.refresh();
    }
    final result = await Api.bloggerCollection(
        page: _pageIndex, pageSize: 30, sortType: _sorType);
    if (result.isNotEmpty) {
      List<CollectionItem> arr = result;
      if (adIndex > 0) {
        arr.forEachIndexed((index, e) {
          if (index != 0 && (index + 1) % adIndex == 0) {
            ///插入广告
            arr.insert(index + 1, CollectionItem.ad());
          }
        });
      }
      pageController.appendLastPage(arr);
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
    request = false;
    update();
    _loadData(isRefresh: true, tagTitle: title.value);

    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    _loadData(isRefresh: false, tagTitle: title.value);

    return super.onLoad();
  }

  setListIndex(List<String> list, int index) {
    pageController.refresh();
    request = true;
    update();
    if (list == state.list1) {
      state.index1 = index;
      state.index2 = 0;
    } else if (list == state.list2) {
      state.index2 = index;
    }
    _sorType = index + 1;
    _loadData(isRefresh: true, tagTitle: title.value);
    update(["buildSelectBtn"]);
  }

  void switchBtn() {
    isList = !isList;
    update();
  }

  int? classifyId;
  RxString title = "".obs;

  void initTag() {
    classifyId = int.tryParse(Get.parameters['classifyId'] ?? '') ?? 0;
    title.value = Get.parameters['title'] ?? "";
    update();
    pageController.refresh();
    _loadData(isRefresh: true, tagTitle: title.value);
  }
}
