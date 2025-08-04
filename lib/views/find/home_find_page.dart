/*
 * @Author: wdz
 * @Date: 2025-06-18 16:49:57
 * @LastEditTime: 2025-07-04 21:12:48
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/find/home_find_page.dart
 */
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'home_find_common/home_find_common_logic.dart';
import 'home_find_common/home_find_common_page.dart';
import 'home_find_controller.dart';

///发现
class HomeFindPage extends GetView<HomeFindController> {
  const HomeFindPage({super.key});

  AppBar _buildAppBar() {
    Get.put(HomeFindCommonLogic(type: 0), tag: "0");
    Get.put(HomeFindCommonLogic(type: 1), tag: "1");
    Get.put(HomeFindCommonLogic(type: 2), tag: "2");
    Get.put(HomeFindCommonLogic(type: 3), tag: "3");
    return AppBar(
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: TabBar(
        controller: controller.findTopTabController,
        isScrollable: false,
        indicator: const BoxDecoration(color: COLOR.transparent),
        indicatorPadding: EdgeInsets.zero,
        labelColor: COLOR.color_d439fe,
        unselectedLabelColor: COLOR.white,
        labelStyle: TextStyle(fontSize: 18.w, fontWeight: FontWeight.w600),
        labelPadding: EdgeInsets.symmetric(horizontal: 8.w),
        dividerColor: COLOR.scaffoldBg,
        unselectedLabelStyle: TextStyle(fontSize: 15.w),
        tabs: controller.tabs,
      ),
    );
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.findTopTabController,
      children: <Widget>[
        const HomeFindCommonPage(
          index: "1",
        ).keepAlive,
        const HomeFindCommonPage(
          index: "2",
        ).keepAlive,
        const HomeFindCommonPage(
          index: "0",
        ).keepAlive,
        const HomeFindCommonPage(
          index: "3",
        ).keepAlive,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildTabBarView(),
    );
  }
}
