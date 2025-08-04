import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../components/diolog/dialog.dart';
import '../../../components/easy_toast.dart';
import '../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../components/popups/buy_fail_dialog.dart';
import '../../../http/api/api.dart';
import '../../../model/collection/collection_model.dart';
import '../../../model/video_base_model.dart';
import '../../../services/user_service.dart';
import '../../../utils/enum.dart';

import 'package:aibaba_app/components/base_refresh/base_refresh_controller.dart';

///合集列表
class HomeCollectionDetailListLogic extends BaseRefreshController
    with GetTickerProviderStateMixin {
  bool isList = false;
  PagingController<int, VideoBaseModel> pageController =
      PagingController<int, VideoBaseModel>(firstPageKey: 1);
  Map<String, dynamic> bodyParmas = {};
  int? collectionId;
  var collectionItem = CollectionItem.fromJson({}).obs;

  @override
  void onInit() {
    super.onInit();
    pageController.addPageRequestListener((page) {
      _loadData(
          pageKey: 1, tagTitle: title.value, pageSize: _pageSize, type: 1);
    });
  }

  final _pageSize = 30;
  var nextPageKey = 1;
  bool request = false;

  ///1-最新 2-本周最热 3-最多观看 4-推荐
  var _sorType = 1;
  var isLastPage = false;
  var adIndex =
      adHelper.getInsertIntervalWeight(AdApiType.ONE_COLUMN_WATERFALL_VERTICAL);

  void _loadData({
    required String tagTitle,
    required int type,
    required int pageKey,
    required int pageSize,
  }) async {
    pageController.refresh();
    final result = await Api.fetchVideosByTag(
      page: nextPageKey,
      tagTitle: tagTitle,
      pageSize: _pageSize,
      collectionId: collectionId,
      type: 1,
      videoMark: 1,
    );
    if (result != null) {
      List<VideoBaseModel> arr = result;
      if (adIndex > 0) {
        arr.forEachIndexed((index, e) {
          if (index != 0 && (index + 1) % adIndex == 0) {
            ///插入广告
            arr.insert(index + 1, VideoBaseModel.ad());
          }
        });
      }
      isLastPage = result.length < _pageSize;
      if (isLastPage) {
        pageController.appendLastPage(result);
      } else {
        nextPageKey = pageKey + 1;
        pageController.appendPage(result, nextPageKey as int?);
      }
      update();
    } else {
      pageController.appendLastPage([]);
    }
    update();
  }

  void bloggerCollectionDetails({
    required int collectionId,
  }) async {
    request = true;
    collectionItem.value = (await Api.bloggerCollectionDetails(
      collectionId: collectionId,
    ))!;
    update();
  }

  @override
  Future<IndicatorResult> onRefresh({bool isRefresh = false}) async {
    pageController.refresh();
    request = false;
    update();
    _loadData(pageKey: 1, tagTitle: title.value, pageSize: _pageSize, type: 1);

    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() {
    request = false;
    if (!isLastPage) {
      _loadData(
          pageKey: nextPageKey,
          tagTitle: title.value,
          pageSize: _pageSize,
          type: 1);
    }
    return super.onLoad();
  }

  void switchBtn() {
    isList = !isList;
    update();
  }

  int? classifyId;
  RxString title = "".obs;

  void onTapGoldBuy() => _buyAction();

  // 购买
  Future _buyAction() async {
    if (collectionItem == null) return;
    final userService = Get.find<UserService>();
    final goldOk = userService.checkGold(collectionItem.value.price!);
    if (!goldOk) {
      BuyFailDialog().show();
      return;
    }
    final context = Get.context;
    if (context == null) return;
    showToPayDialog(
      context,
      buyType: BuyVideoType.video,
      originPrice: collectionItem.value.price ?? 0,
      onPay: () async {
        final ok = await FutureLoadingDialog(
          Api.purBloggerCollection(
              collectionId: collectionItem.value.collectionId ?? 0),
          tips: '金币购买中...',
        ).show();
        if (ok != true) return;
        EasyToast.show('购买成功!');
        userService.updateAPIAssetsInfo();
        _loadData(
            pageKey: 1, tagTitle: title.value, pageSize: _pageSize, type: 1);
      },
    );
  }
}
