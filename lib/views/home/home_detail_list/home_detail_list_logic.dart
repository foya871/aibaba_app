import 'package:aibaba_app/components/ad/ad_enum.dart';
import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../http/api/api.dart';
import '../../../model/video_base_model.dart';
import '../../../utils/enum.dart';

import '../home_collection_list/home_collection_list_state.dart';
import 'home_detail_list_state.dart';
import 'package:aibaba_app/components/base_refresh/base_refresh_controller.dart';

class HomeDetailListLogic extends BaseRefreshController
    with GetTickerProviderStateMixin {
  final HomeDetailListState state = HomeDetailListState();
  bool isList = false;
  PagingController<int, VideoBaseModel> pageController =
      PagingController<int, VideoBaseModel>(firstPageKey: 1);
  int? classifyId;
  int? zoneId;
  RxString title = "".obs;
  var adIndex = adHelper.getInsertIntervalWeight(
    AdApiType.ONE_COLUMN_WATERFALL_VERTICAL,
  );

  @override
  void onInit() {
    super.onInit();
    classifyId = int.tryParse(Get.parameters['classifyId'] ?? '') ?? 0;
    zoneId = int.tryParse(Get.parameters['zoneId'] ?? '') ?? 0;
    title.value = Get.parameters['title'] ?? "";
    pageController.addPageRequestListener((page) {
      _loadData(isRefresh: true, tagTitle: title.value, videoMark: 1);
    });
  }

  int _pageIndex = 1;
  final _pageSize = 30;
  bool request = false;
  var isLastPage = false;
  var nextPageKey = 1;

  ///1-最新 2-本周最热 3-最多观看 4-推荐
  var _sorType = 1;

  void _loadData({
    required bool isRefresh,
    required String? tagTitle,
    required int videoMark,
  }) async {
    if (isRefresh) {
      _pageIndex = 1;
      pageController.refresh();
    }
    if (zoneId != 0) {
      tagTitle = null;
    }
    final result = await Api.fetchVideosByTag(
      page: _pageIndex,
      zoneId: zoneId == 0 ? null : zoneId,
      pageSize: _pageSize,
      videoMark: 1,
      type: _sorType,
      tagTitle: tagTitle,
    );
    if (result!.isNotEmpty) {
      List<VideoBaseModel> arr = result;
      if (adIndex > 0) {
        arr.forEachIndexed((index, e) {
          if (index != 0 && (index + 1) % adIndex == 0) {
            ///插入广告
            arr.insert(index + 1, VideoBaseModel.ad());
          }
        });
      }
      pageController.appendLastPage(arr!);
      _pageIndex++;
    } else {
      pageController.appendLastPage([]);
    }
    request = false;
    update();
  }

  @override
  Future<IndicatorResult> onRefresh({bool isRefresh = false}) async {
    // TODO: implement onRefresh

    _loadData(isRefresh: true, tagTitle: title.value, videoMark: 1);

    return IndicatorResult.success;
  }

  setListIndex(List<String> list, int index) {
    if (list == state.list1) {
      state.index1 = index;
      state.index2 = 0;
    } else if (list == state.list2) {
      state.index2 = index;
    }
    _sorType = index + 1;

    _loadData(isRefresh: true, tagTitle: title.value, videoMark: 1);
    update(["buildSelectBtn"]);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    request = false;
    _loadData(isRefresh: false, tagTitle: title.value, videoMark: 1);
    return super.onLoad();
  }

  void switchBtn() {
    isList = !isList;
    update();
  }
}
