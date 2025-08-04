import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_info_model.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../http/api/api.dart';
import '../../../model/community/video_label_model.dart';
import '../../../model/tags_model.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/enum.dart';

import 'home_find_common_state.dart';
import 'package:aibaba_app/components/base_refresh/base_refresh_controller.dart';

class HomeFindCommonLogic extends BaseRefreshController
    with GetTickerProviderStateMixin {
  final HomeFindCommonState state = HomeFindCommonState();
  final refreshController = EasyRefreshController();
  bool isList = false;
  int selectIndex = -1;
  late var tabController =
      TabController(length: state.tabs.length, vsync: this);
  PagingController<int, VideoBaseModel> pageController =
      PagingController<int, VideoBaseModel>(firstPageKey: 1);
  Map<String, dynamic> bodyParmas = {};
  RxList<VideoLabelModel> tags = <VideoLabelModel>[].obs;
  List<TagsModel> tagList = [];
  List<AdInfoModel> advertisementList = [];
  final int type;
  RxInt total = 0.obs; //多少部
  var adIndex =
      adHelper.getInsertIntervalWeight(AdApiType.ONE_COLUMN_WATERFALL_VERTICAL);

  HomeFindCommonLogic({required this.type});

  var _sorType = 1;

  @override
  void onInit() {
    super.onInit();
    pageController.addPageRequestListener((page) {
      _loadData(page);
    });
  }

  final _pageSize = 30;
  var nextPageKey = 1;
  bool request = true;

  void _loadData(int pageKey) async {
    request = true;
    /**0-普通视频 1-精选VIP视频 2-精选付费视频 3-至尊视频 */
    final result = await Api.fetchQueryGetByIntegrated(
      page: pageKey,
      pageSize: _pageSize,
      videoType: type,
      sortType: _sorType,
    );
    List<VideoBaseModel> dataList = ((result["data"] ?? []) as List)
        .map((e) => VideoBaseModel.fromJson(e))
        .toList();

    if (result != null) {
      final isLastPage = dataList.length < _pageSize;
      List<VideoBaseModel> arr = dataList;
      if (adIndex > 0) {
        arr.forEachIndexed((index, e) {
          if (index != 0 && (index + 1) % adIndex == 0) {
            ///插入广告
            arr.insert(index + 1, VideoBaseModel.ad());
          }
        });
      }
      if (isLastPage) {
        pageController.appendLastPage(arr);
      } else {
        nextPageKey = pageKey + 1;
        pageController.appendPage(arr, nextPageKey as int?);
      }
      update();
    } else {
      pageController.appendLastPage([]);
    }
    request = false;
    total.value = result["total"];
    update();
  }

  setListIndex(List<String> list, int index) {
    request = true;
    update();
    if (list == state.list1) {
      state.index1 = index;
      state.index2 = 0;
    } else if (list == state.list2) {
      state.index2 = index;
    }
    pageController.refresh();
    _sorType = index + 1;
    _loadData(1);
    update(["buildSelectBtn"]);
  }

  @override
  Future<IndicatorResult> onLoad() {
    request = false;
    _loadData(nextPageKey);
    return super.onLoad();
  }

  void switchBtn() {
    isList = !isList;
    update();
  }

  @override
  Future<IndicatorResult> onRefresh({bool isRefresh = false}) async {
    // TODO: implement onRefresh
    pageController.refresh();
    _loadData(1);
    return IndicatorResult.success;
  }
}
