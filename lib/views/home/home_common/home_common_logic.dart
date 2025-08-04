import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_info_model.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../http/api/api.dart';
import '../../../model/classify/classify_models.dart';
import '../../../model/community/video_label_model.dart';
import '../../../model/tags_model.dart';
import '../../../model/video_base_model.dart';
import '../../../model/zoneinfomodel.dart';
import '../../../routes/routes.dart';

import '../../../utils/enum.dart';

import 'home_common_state.dart';
import 'package:aibaba_app/components/base_refresh/base_refresh_controller.dart';

class HomeCommonLogic extends BaseRefreshController
    with GetTickerProviderStateMixin {
  final HomeCommonState state = HomeCommonState();
  final refreshController = EasyRefreshController();
  bool isList = false;
  int selectIndex = -1;
  late var tabController =
      TabController(length: state.tabs.length, vsync: this);
  PagingController<int, VideoBaseModel> pageController =
      PagingController<int, VideoBaseModel>(firstPageKey: 1);
  Map<String, dynamic> bodyParmas = {};
  RxList<VideoLabelModel> tags = <VideoLabelModel>[].obs;
  List<ZoneInfoModel> zoneList = [];
  List<ZoneInfoModel> tagList2 = [];
  List<ZoneInfoModel> adList = [];
  List<AdInfoModel> adListJump = [];
  List<AdInfoModel> advertisementList = [];
  final ClassifyModel model;
  var adIndex =
      adHelper.getInsertIntervalWeight(AdApiType.ONE_COLUMN_WATERFALL_VERTICAL);

  HomeCommonLogic({required this.model});

  ///：1-最新 2-精选推荐 3-最热影片 2-观看最多
  var _sorType = 1;
  var isLastPage = false;

  @override
  void onInit() {
    super.onInit();
    pageController.addPageRequestListener((page) {
      _loadData(page);
    });
    _fetchTags();
  }

  final _pageSize = 30;
  var nextPageKey = 1;
  bool request = true;

  //专题
  void setSelectIndext2(int index) {
    this.selectIndex = index;
    Get.toNamed(Routes.homeDetailListPage, parameters: {
      "title": tagList2[index].zoneTitle,
      "zoneId": "${tagList2[index].zoneId}"
    });
  }

  void _loadData(int pageKey) async {
    request = true;
    final result = await Api.fetchQueryVideosClassify(
      page: pageKey,
      pageSize: _pageSize,
      collectionId: null,
      classifyId: model.classifyId ?? 0,
      sortType: _sorType,
    );
    if (result != null) {
      isLastPage = result.length < _pageSize;
      List<VideoBaseModel> arr = result;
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
    update();
  }

  void _fetchTags() async {
    if (model == null) return;
    adListJump = adHelper.getAdLoadInOrder(AdApiType.TEXT);
    for (final ad in adListJump) {
      adList.add(ZoneInfoModel(
        id: ad.adId.toString(),
        zoneId: 0,
        zoneTitle: ad.adName!,
        classifyId: -1,
        sortNum: 1,
        videoNum: 20,
        status: true,
        isAd: true,
        createdAt: "2023-10-01T00:00:00Z",
        updatedAt: "2023-10-01T00:00:00Z",
      ));
    }
    zoneList = (await Api.fetchZoneListByClassifyIdList(
            classifyId: model.classifyId, page: null, pageSize: null)) ??
        [];
    tagList2.addAll(adList);
    tagList2.addAll(zoneList);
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
  Future<IndicatorResult> onLoad() async {
    request = false;
    final result = await Api.fetchQueryVideosClassify(
      page: nextPageKey,
      pageSize: _pageSize,
      collectionId: null,
      classifyId: model?.classifyId ?? 0,
      sortType: _sorType,
    );
    pageController.appendPage(result!, nextPageKey as int?);
    update();
    if (result!.length < _pageSize) {
      return IndicatorResult.noMore;
    }
    nextPageKey++;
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
