import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/services/storage_service.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/views/ai/ai_webview.dart';
import 'package:aibaba_app/views/webview/webview_page.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/community/community_child_page.dart';
import 'package:aibaba_app/views/home/home_common/home_common_logic.dart';
import 'package:aibaba_app/views/home/home_video_page.dart';
import 'package:aibaba_app/views/portray/portray_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/views/community/community_page_controller.dart';

import '../../assets/styles.dart';
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import 'home_collection_page/home_collection_page.dart';
import 'home_controller.dart';
import 'home_recommend_page/home_recommend_page.dart';

class HomePage extends GetView<HomePageController> {
  const HomePage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      leading: null,
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      backgroundColor: controller.tabInitIndex.value == 0
          ? const Color(0xff2d2d2d)
          : COLOR.themColor,
      iconTheme: const IconThemeData(color: COLOR.transparent),
      title: Row(
        children: <Widget>[
          Expanded(child: _buildTabBar()),
          30.horizontalSpace,
          GestureDetector(
            child: Container(
                margin: EdgeInsets.only(left: 30.w, right: 10.w),
                height: 32.w,
                decoration: BoxDecoration(
                  color: COLOR.color_444444,
                  borderRadius: Styles.borderRadius.all(16.w),
                ),
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                alignment: Alignment.center,
                child: Row(
                  children: [
                    Image.asset(
                      AppImagePath.app_default_search,
                      width: 16.w,
                      height: 16.w,
                      color: COLOR.white,
                    ),
                    10.horizontalSpace,
                    Text(
                      '搜一搜',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 14.w,
                      ),
                    ),
                  ],
                )),
            onTap: () {
              Get.toSearchPage(classifyId: 0);
            },
          )
        ],
      ),
      titleSpacing: 0,
    );
  }

  Widget _buildTabBar() {
    return SizedBox(
        height: 40.w,
        child: TabBar(
          controller: controller.homeTopTabController,
          isScrollable: false,
          indicator: const BoxDecoration(color: COLOR.transparent),
          indicatorPadding: EdgeInsets.zero,
          labelColor: COLOR.color_d439fe,
          unselectedLabelColor: COLOR.white,
          dividerColor: COLOR.scaffoldBg,
          labelStyle: TextStyle(fontSize: 18.w, fontWeight: FontWeight.w600),
          labelPadding: EdgeInsets.symmetric(horizontal: 8.w),
          unselectedLabelStyle: TextStyle(fontSize: 15.w),
          tabs: controller.tabs.map((e) => Tab(text: e)).toList(),
        ));
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.homeTopTabController,
      children: <Widget>[
        HomeVideoPage(controller).keepAlive,
        const HomeRecommendPage().keepAlive,
        const HomeCollectionPage().keepAlive,
        const AiWebview().keepAlive,
      ],
    );
  }

  Widget _buildDouYinEntry() => Image.asset(
        AppImagePath.short_douyin_entry,
        width: 49.w,
        height: 49.w,
      ).onTap(() => Get.toNamed(Routes.douYin));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          _buildTabBarView(),
          Positioned(
            right: 5.w,
            bottom: 0,
            child: _buildDouYinEntry(),
          )
        ],
      ),
    );
  }
}
