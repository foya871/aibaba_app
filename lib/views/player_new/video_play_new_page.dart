/*
 * @Author: wdz
 * @Date: 2025-06-27 17:29:26
 * @LastEditTime: 2025-07-30 15:05:07
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/player_new/video_play_new_page.dart
 */
import 'package:aibaba_app/views/player_new/views/av_player_loading.dart';
import 'package:aibaba_app/views/player_new/controllers/video_play_new_controller.dart';
import 'package:aibaba_app/views/player_new/helper/ext.dart';
import 'package:aibaba_app/views/player_new/views/lucky_bg_view.dart';
import 'package:aibaba_app/views/player_new/views/start_ad.dart';
import 'package:aibaba_app/views/player_new/views/timer_ad.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aibaba_app/assets/styles.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:aibaba_app/views/player_new/views/play_intro_new_view.dart';
import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../model/video/video_detail_model.dart';
import '../../utils/logger.dart';
import 'views/comment_list.dart';
import 'views/choose_line_new_view.dart';
import 'views/permission_new_view.dart';
import 'views/vip_permission_new_view.dart';

/// 长视频播放详情页面
class VideoPlayNewPage extends GetView<VideoPlayNewController> {
  const VideoPlayNewPage({super.key});

  ///是否可见
  void _visibleAction(VisibilityInfo info) {
    var isRegister = Get.isRegistered<VideoPlayNewController>();
    if (isRegister) {
      logger.d("_visibleAction = ${info.visibleFraction}");
      if (info.visibleFraction == 0.0) {
        /// push了或者销毁了
        final isLive = Get.isRegistered<VideoPlayNewController>() ||
            Get.isPrepared<VideoPlayNewController>();
        if (isLive) {
          ///暂停
          final controller = Get.find<VideoPlayNewController>();
          controller.playerController.pause();
        }
      }
    }
  }

  ///顶部播放器
  _buildPlayBox(BuildContext context) {
    final videoH = Get.width / (16.0 / 9.0);
    return SizedBox(
      height: videoH,
      child: Stack(
        children: [
          //播放器
          GenericPlayer(
            key: ValueKey(video.playPath ?? ''),
            GenericPlayerModel(
              playUrl: video.playerPath,
              coverImg: video.hCover,
            ),
            option: GenericPlayerOption(
              controller: controller.playerController,
              isLongVideo: true,
              width: Get.width,
              height: videoH,
              autoPlay: false,
              onCompleted: controller.onComplete,
              onPosition: controller.onPlayPosition,
              videoAsp: controller.videoAsp,
            ),
          ),

          // StopAdNew(vc: controller),
          //权限广告
          PermissionNewView(vc: controller),
          //VIP遮盖
          VipPermissionNewView(vc: controller),
          //倒计时广告
          TimerAd(vc: controller),
          //开头广告
          StartAd(vc: controller),
        ],
      ),
    );
  }

  Widget _buildItem(
      {required String title, required String icon, VoidCallback? onTap}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(icon, width: 15.w, height: 15.w),
        5.horizontalSpace,
        TextView(
          text: title,
          color: Colors.white.withValues(alpha: 0.6),
          fontSize: 13.w,
        )
      ],
    ).onTap(onTap);
  }

  _buildTabHeaders(List<String> titles) {
    final tabView = titles.map((e) {
      if (e == '详情') return Tab(text: e);
      final num = controller.video.value.commentNum ?? 0;
      final hasComment = num > 0;

      ///评论单独处理
      return Row(
        children: [
          Tab(text: e),
          SizedBox(width: 3.w),
          if (hasComment) TextView(text: '$num')
        ],
      );
    }).toList();

    final line = controller.video.value.cdnRes?.line ?? '';
    final currentLine = line.isEmpty ? '更换线路' : line;
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TabBar(
          tabs: tabView,
          controller: controller.tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorSize: TabBarIndicatorSize.label,
          indicator: EasyFixedIndicator(
              borderRadius: Styles.borderRadius.m,
              color: COLOR.color_d439fe,
              width: 9.w,
              height: 2.w),
          labelStyle: TextStyle(
              color: Colors.white, fontSize: 16.w, fontWeight: FontWeight.bold),
          unselectedLabelStyle: TextStyle(
              color: COLOR.white.withValues(alpha: 0.6), fontSize: 16.w),
          indicatorPadding: EdgeInsets.only(bottom: 3.w),
          dividerColor: Colors.transparent,
        ),
        Expanded(
            child: Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: controller.video.value.exIsShowLine
                ? _buildLine(currentLine)
                : Obx(() {
                    return LuckyBag(
                      mode: controller.mode.value,
                      toWatch: controller.toWatch,
                      toReceive: controller.toReceive,
                    );
                  }),
          ),
        )),
      ],
    );
  }

  Widget _buildLine(String currentLine) {
    return _buildItem(
      title: currentLine,
      icon: AppImagePath.player_icon_line,
      onTap: () => Get.bottomSheet(
        isDismissible: true,
        isScrollControlled: true,
        ChooseLineNewView(
          selectedId: controller.video.value.cdnRes?.id,
          onTap: (line) {
            controller.changeLine(line);
            Get.back();
          },
        ),
      ),
    );
  }

  Widget _buildBottom() {
    final titles = ["详情", "评论"];
    return Expanded(
      child: DefaultTabController(
        length: titles.length,
        child: Column(
          children: [
            _buildTabHeaders(titles),
            Expanded(
              child: TabBarView(
                controller: controller.tabController,
                children: [
                  PlayIntroNewView(vc: controller).keepAlive,
                  PlayCommentList(
                    videoId: controller.video.value.videoId ?? 0,
                    vc: controller,
                  ).keepAlive,
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  VideoDetail get video => controller.video.value;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('video-player'),
      onVisibilityChanged: _visibleAction,
      child: SafeArea(
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: COLOR.scaffoldBg,
          body: controller.obx(
            (_) {
              return Center(
                key: ValueKey(video.playPath ?? ''),
                child: Column(
                  children: [
                    _buildPlayBox(context),
                    _buildBottom(),
                  ],
                ),
              );
            },
            onLoading: const AvPlayerLoading(),
          ),
        ),
      ),
    );
  }
}
