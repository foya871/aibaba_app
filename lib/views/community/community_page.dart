/*
 * @Author: wdz
 * @Date: 2025-06-18 16:15:46
 * @LastEditTime: 2025-07-04 21:13:08
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/community/community_page.dart
 */
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/views/comics/commic_tabview.dart';
import 'package:aibaba_app/views/community/community_child_page.dart';
import 'package:aibaba_app/views/community/community_page_controller.dart';
import 'package:aibaba_app/views/game/game_tabview.dart';
import 'package:aibaba_app/views/novel/novel_tabview.dart';
import 'package:aibaba_app/views/portray/portray_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityPage extends GetView<CommunityPageController> {
  const CommunityPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      backgroundColor: const Color(0xff2d2d2d),
      title: TabBar(
        controller: controller.tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicator: const BoxDecoration(color: COLOR.transparent),
        indicatorPadding: EdgeInsets.zero,
        labelColor: COLOR.color_d439fe,
        unselectedLabelColor: COLOR.white,
        labelStyle: TextStyle(fontSize: 18.w, fontWeight: FontWeight.w600),
        labelPadding: EdgeInsets.symmetric(horizontal: 8.w),
        unselectedLabelStyle: TextStyle(fontSize: 15.w),
        dividerColor: COLOR.scaffoldBg,
        tabs: controller.tabs,
      ),
    );
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: <Widget>[
        const CommunityChildPage(),
        GameCommunityPage(),
        CommicCommunityPage(),
        const PortrayPage(),
        NovelCommunityPage(),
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
