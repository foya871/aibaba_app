import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../components/app_bar/extend_transparent_app_bar.dart';
import '../../components/base_page/base_error_widget.dart';
import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../utils/color.dart';
import '../player_new/views/av_player_loading.dart';
import 'dou_yin_page_controller.dart';
import 'short_video_player/short_video_player_page.dart';
import 'short_video_player/short_video_player_remote_api.dart';

class DouYinPage extends GetView<DouYinPageController> {
  const DouYinPage({super.key});

  List<String> get tabs => controller.tabs;

  Widget _buildTabBar() => SizedBox(
        width: 110.w,
        child: TabBar(
          controller: controller.tabController,
          tabs: tabs.map((e) => Text(e)).toList(),
          indicatorColor: COLOR.transparent,
          indicator: const EasyFixedIndicator(height: 0, width: 0),
          indicatorWeight: 0,
          dividerHeight: 0,
          labelStyle: TextStyle(
            color: COLOR.primaryText,
            fontSize: 18.w,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 18.w,
            fontWeight: FontWeight.w500,
            color: COLOR.color_9f9f9f,
          ),
          labelPadding: EdgeInsets.zero,
        ),
      );

  Widget _buildTabBarView(double topHeight) => TabBarView(
        controller: controller.tabController,
        children: [
          const ShortVideoPlayerPage.remote(
            remoteApi: ShortVideoRecommendApi(),
          ).keepAlive,
          if (controller.discoverClassify != null)
            ShortVideoPlayerPage.remote(
              remoteApi: ShortVideoDiscoverApi(
                controller.discoverClassify!.classifyId,
              ),
            ).keepAlive,
        ],
      );

  AppBar _buildAppBar() => ExtendTransparentAppBar(
        title: _buildTabBar(),
        centerTitle: true,
        // actions: [
        //   Image.asset(
        //     AppImagePath.short_search,
        //     width: 20.w,
        //     height: 20.w,
        //   ).baseMarginR.onTap(() => Get.toSearchPage(classifyId: 0))
        // ],
      );

  @override
  Widget build(BuildContext context) {
    final appBar = _buildAppBar();
    final topHeight =
        ScreenUtil().statusBarHeight + appBar.preferredSize.height;
    return controller.obx(
      (_) => Scaffold(
        extendBodyBehindAppBar: true,
        appBar: _buildAppBar(),
        body: _buildTabBarView(topHeight),
      ),
      onLoading: const AvPlayerLoading(),
      onError: (error) => BaseErrorWidget(
        onTap: controller.fetchDiscoverClassify,
      ),
    );
  }
}
