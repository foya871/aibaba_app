/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:56:27
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/player_new/controllers/video_play_new_controller.dart
 */

import 'dart:async';
import 'dart:math';

import 'package:aibaba_app/views/player_new/helper/ext.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/video/cdn_model.dart';
import 'package:aibaba_app/model/video/video_detail_model.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/utils/enum.dart';
import 'package:aibaba_app/utils/logger.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_info_model.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../helper/enums.dart';

/// 此类是视频播放器的Controller
/// [VideoPlayNewPage] 对应业务UI
/// 目前由多个View共同持有
/// [ChooseLineNewView],选择线路
/// [StartAdNew],开始广告
/// [ChooseSerialVideosNeView],选择剧集
/// [PlayIntroNeView],简介
/// [StopAdNe],结束广告
/// [VideoProgressDownloadNewButton],视频下载
/// [VipPermissionNeView],权限处理
class VideoPlayNewController extends GetxController
    with StateMixin, GetSingleTickerProviderStateMixin {
  var mode = LucyMode.dismiss.obs;
  final GenericPlayerController playerController = GenericPlayerController();

  ///左下角倒计时广告
  int timerAdCount = 0;
  RxBool showTimerAd = false.obs;
  Timer? timerTimer;
  AdInfoModel timerAd = AdInfoModel.fromJson({});

  bool get _timerAdIsNull => timerAd.adId == AdInfoModel.fromJson({}).adId;

  ///开头广告
  int startTimerAdCount = 0;
  RxBool showStartAd = false.obs;
  Timer? startAdTimer;
  AdInfoModel startAd = AdInfoModel.fromJson({});

  bool get _startAdIsNull => startAd.adId == AdInfoModel.fromJson({}).adId;

  ///video播放的Model
  Rx<VideoDetail> video = VideoDetail.fromJson({}).obs;

  ///视频列表的model
  RxList<VideoBaseModel> guessLikeItems = <VideoBaseModel>[].obs;

  ///获取视频的ID
  int get _videoId => video.value.videoId ?? 0;

  ///判断视频是否为null
  bool get videoEmpty =>
      video.value.videoId == VideoDetail.fromJson({}).videoId;

  ///是否显示VIP权限框
  bool showVipPermission = false;

  ///是否是第一次进入播放页
  bool _firstIn = true;

  var _playPosition = Duration.zero;
  var _startPlay = false;

  ///刷新
  void _updateUI() {
    debugPrint("_updateUI");
    update();
  }

  ///是否展示暂停广告
  RxBool showStopAd = false.obs;

  /// 介绍和评论之间的tabBar
  late TabController tabController;

  double get videoAsp {
    var w = video.value.width ?? 0.0;
    if (w == 0) w = 16.0;
    var h = video.value.height ?? 0.0;
    if (h == 0) h = 9.0;
    return w / h;
  }

  /// 初始化
  /// 初始tabView
  /// 视频id
  /// 获取视频详情
  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    Get.find<UserService>().updateAPIAssetsInfo();
    final videoId = Get.arguments;
    fetchVideoDetailByVideoId(videoId);
    super.onInit();
  }

  void _resetBeforePlay() {
    _startPlay = false;
    //开头广告
    startAdTimer?.cancel();
    showStartAd.value = false;
    startAd = AdInfoModel.fromJson({});
    final startItem = AdUtils().getAdInfo(AdApiType.LONG_VIDEO_PLAY_START);
    if (startItem != null) {
      startAd = startItem;
      startTimerAdCount = startAd.minStaySecond ?? 10;
    }

    ///倒计时广告
    timerTimer?.cancel();
    showTimerAd.value = false;
    timerAd = AdInfoModel.fromJson({});
    final _ = AdUtils().getAdInfo(AdApiType.PLAY_PAGE_THUMBNAIL);
    if (_ != null) {
      timerAd = _;
      timerAdCount = _.minStaySecond ?? 10;
    }
  }

  ///切换播放源
  ///切换对应的布局状态并刷新
  ///如果是第一次进入页面，则显示loading
  ///否则直接切换
  ///开始片头广告倒计时
  ///猜你喜欢部分的数据刷新
  fetchVideoDetailByVideoId(int videoId) async {
    _resetBeforePlay();
    _reportHistory();
    change(null, status: RxStatus.loading());
    final resp = await Api.fetchVideoDetailByVideoId(videoId: videoId);
    change(null, status: RxStatus.success());
    if (resp == null) return;
    video.value = resp;
    mode.value = video.value.exLucyMode;
    _updateUI();
    fetchGuessLikeList(videoId: videoId);
    _startAdTimerStart();
  }

  ///VIP购买弹框
  void showOpenVipSheet() => showToOpenVipDialog(Get.context!,
      onLeftButton: () => Get.toVip(),
      onPaySuccess: () {
        //直接购买会员成功
      });

  ///视频购买弹框
  void showBuyVideoPermissionSheet() {
    final price = video.value.price ?? 0;
    showToPayDialog(
      Get.context!,
      originPrice: price,
      buyType: BuyVideoType.video,
      onPay: () {
        _buyAction();
      },
    );
  }

  ///是否是vip视频
  bool get isVipVideo => video.value.reasonType == VideoReasonTypeValueEnum.VIP;

  ///是否需要购买
  bool get isPurVideo =>
      video.value.reasonType == VideoReasonTypeValueEnum.NeedPay;

  @override
  void onClose() {
    _reportHistory();
    tabController.dispose();
    logger.d("destroy called,release memory!");
    super.onClose();
  }

  ///左下角倒计时
  _timerAdStart() {
    if (!_timerAdIsNull && !showTimerAd.value) {
      showTimerAd.value = true;
      timerTimer = Timer.periodic(
        const Duration(seconds: 1),
        (timer) {
          if (timerAdCount > 0) {
            timerAdCount -= 1;
          } else {
            timer.cancel();
            showTimerAd.value = false;
          }
          _updateUI();
        },
      );
    }
  }

  ///开头
  _startAdTimerStart() {
    if (!_startAdIsNull) {
      showStartAd.value = true;
      startAdTimer = Timer.periodic(
        const Duration(seconds: 1),
        (timer) {
          if (startTimerAdCount > 0) {
            startTimerAdCount -= 1;
          } else {
            timer.cancel();
            showStartAd.value = false;
            playerController.rePlay();
            _timerAdStart();
          }
          _updateUI();
        },
      );
    }
  }

  void onComplete(bool e) {
    if (e) {
      if (video.value.canWatch == false) {
        playerController.pause();
        if (!showVipPermission) {
          showVipPermission = true;
          _updateUI();
        }
      }
    }
  }

  void onPlayPosition(Duration pos) {
    _playPosition = pos;
    if (!_startPlay) {
      _startPlay = true;
      playerController.pause();
      if (_startAdIsNull) _timerAdStart();
    }
  }

  ///切换线路
  void changeLine(CdnRsp resp) async {
    change(null, status: RxStatus.loading());
    await Future.delayed(const Duration(milliseconds: 100));
    var previous = video.value;
    previous.cdnRes = resp;
    video.value = previous;
    change(null, status: RxStatus.success());
    _updateUI();
  }

  ///业务操作接口处理

  /// 上面的业务弹框
  /// type 对应[CenterBusinessType]
  /// [rewardNum] 对应奖励的数量
  /// [rewardType] 对应奖励的种类
  void showDialog(int type, {String? rewardNum, String? rewardType}) {
    var centerType = CenterBusinessType.fromType(type);
    var dynamicTexts = businessCenterValue(centerType,
        rewardNum: rewardNum, rewardType: rewardType);
    showCommonCenterDialog(
        type: centerType,
        dynamicTexts: dynamicTexts,
        onBottomTap: (type) {
          switch (type) {
            case CenterBusinessType.luckyBag:
              Get.toVip();
              break;
            case CenterBusinessType.luckyReward:
            case CenterBusinessType.recommend:
            case CenterBusinessType.call:
            case CenterBusinessType.hotStyle:
              hotStyleDialog();
              break;
            case CenterBusinessType.popular:
              popularDialog();
              break;
          }
        });
  }

  /// 组装动态文本
  List<String> businessCenterValue(CenterBusinessType type,
      {String? rewardNum, String? rewardType}) {
    List<String> strings = [];
    switch (type) {
      case CenterBusinessType.recommend:
        break;
      case CenterBusinessType.luckyBag:
        break;
      case CenterBusinessType.luckyReward:
        if (rewardNum?.isNotEmpty == true) {
          strings.add(rewardNum!);
        }
        if (rewardType?.isNotEmpty == true) {
          strings.add(rewardType!);
        }
        break;

      case CenterBusinessType.hotStyle:
        strings.add((video.value.goViralLikes ?? 0).toString());
        break;
      case CenterBusinessType.popular:
        strings.add((video.value.realLikes ?? 0).toString());
        break;
      case CenterBusinessType.call:
        strings.add((video.value.goViralLikes ?? 0).toString());
        break;
    }
    return strings;
  }

  /// 组装动态文本
  String businessCenterString(CenterBusinessType type) {
    String text = "";
    switch (type) {
      case CenterBusinessType.recommend:
        text = "官方团队精心推荐";
        break;
      case CenterBusinessType.hotStyle:
        text = "已有${video.value.goViralLikes ?? 0}人打call推荐";
        break;
      case CenterBusinessType.popular:
        text = "已有${video.value.realLikes ?? 0}人喜欢过";
        break;
      case CenterBusinessType.call:
      case CenterBusinessType.luckyBag:
      case CenterBusinessType.luckyReward:
    }
    return text;
  }

  /// 点击爆款弹框
  void hotStyleDialog() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.hotLike(_videoId);
        });
  }

  /// 点击热门弹框
  void popularDialog() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.toggleVideoLike(_videoId, like: false);
        });
    if (resp) {
      if (video.value.like != true) {
        video.value.fakeLikes = video.value.fakeLikes! + 1;
        _updateUI();
      }
    }
  }

  /// 点击观看完整版
  void toWatch() {
    showDialog(CenterBusinessType.luckyBag.type);
  }

  /// 点击领取福袋
  void toReceive() async {
    final luckBag = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.getLuckBag();
        });
    if (luckBag?.isNotEmpty == true) {
      var model = luckBag![0];
      debugPrint("toReceive model = ${model.toString()}");
      showDialog(CenterBusinessType.luckyReward.type,
          rewardNum: (model.sendNum ?? 0).toString(),
          rewardType: model.prizeName);
      video.value.luckyBag = false;
      mode.value = video.value.exLucyMode;
      _updateUI();
    }
  }

  /// 跳转合集路由
  void toCollection() {
    Get.toNamed(Routes.collection, arguments: video.value.collectionId);
  }

  ///猜你喜欢
  fetchGuessLikeList({required int videoId}) async {
    if (_firstIn) {
      final items = await Api.fetchGuessLikeVideoList(videoId: videoId);
      _firstIn = false;
      if (items != null) {
        guessLikeItems.value = items;
        _updateUI();
      }
    } else {
      ///
      final items = await LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            return await Api.fetchGuessLikeVideoList(videoId: videoId);
          });
      if (items?.isNotEmpty == true) {
        guessLikeItems.value = items!;
        _updateUI();
      }
    }
  }

  //点赞
  toggleLike() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.toggleVideoLike(_videoId, like: video.value.like!);
        });
    if (resp) {
      video.value.like = !video.value.like!;
      video.value.fakeLikes = video.value.like!
          ? video.value.fakeLikes! + 1
          : video.value.fakeLikes! - 1;
      _updateUI();
    }
  }

  ///收藏
  toggleFav() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.toggleVideoFav(_videoId,
              fav: video.value.isFavorite);
        });
    if (resp) {
      video.value.isFavorite = !video.value.isFavorite!;
      video.value.fakeFavorites = video.value.isFavorite!
          ? video.value.fakeFavorites! + 1
          : video.value.fakeFavorites! - 1;
      _updateUI();
    }
  }

  /// 购买
  _buyAction({VoidCallback? purSuccess}) async {
    final service = Get.find<UserService>();

    final ok = service.checkGold(video.value.price!);
    if (!ok) {
      // showPayFailedDialog(Get.context!, onRightButton: () => Get.toWallet());
      Get.toWallet();
      return;
    }

    final purResult = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.purVideo(
          videoId: _videoId,
          payType: 1,
        );
      },
    );
    if (purResult) {
      purSuccess?.call();
      video.value.canWatch = true;
      fetchVideoDetailByVideoId(_videoId);
    }
  }

  ///关注
  feedBack({required String title, VoidCallback? done}) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.feedVideo(videoId: _videoId, title: title);
        });
    if (result) showToast("感谢您的反馈！");
    Get.back();
  }

  ///上报观影记录
  Future<void> _reportHistory() async {
    if (videoEmpty) return;
    if (video.value.canWatch == false) return;
    final postion = _playPosition.inSeconds;
    if (postion < 5) return;
    //上报
    Api.uploadWatchRc(
        duration: video.value.playTime ?? 0,
        lookType: _lookType(),
        videoId: _videoId,
        progress: postion);
  }

  ///观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
  int _lookType() {
    /////视频类型：0-普通视频 1-VIP视频 2-付费视频
    int n = video.value.videoType!;
    switch (n) {
      case 0:
        return 1;
      case 1:
        return 2;
      case 2:
        return 3;
      default:
        return 0;
    }
  }
}
