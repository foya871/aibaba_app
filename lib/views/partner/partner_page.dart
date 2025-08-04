/*
 * @Author: wdz
 * @Date: 2025-06-18 11:50:17
 * @LastEditTime: 2025-07-04 21:10:49
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/partner/partner_page.dart
 */
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/partner/partner_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../utils/color.dart';
import 'partner_controller.dart';

class PartnerPage extends GetView<PartnerController> {
  const PartnerPage({super.key});

  bool get classifyEmpty => controller.classifyList.isEmpty;

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      backgroundColor: const Color(0xff2d2d2d),
      iconTheme: const IconThemeData(color: COLOR.transparent),
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Expanded(child: _buildTabBar()),
          Image.asset(AppImagePath.app_default_official,
                  width: 96.w, height: 32.w)
              .onTap(() => controller.jump2Official()),
          12.horizontalSpace,
        ],
      ),
      titleSpacing: 0,
    );
  }

  Widget _buildTabBar() {
    return SizedBox(
        height: 40.w,
        child: TabBar(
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
          tabs: controller.classifyList
              .map((e) => Tab(text: e.stationName))
              .toList(),
        ));
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: <Widget>[
        ...controller.classifyList.map((e) => PartnerList(station: e)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (classifyEmpty) return const NoData();
    return Scaffold(
      backgroundColor: COLOR.scaffoldBg,
      appBar: _buildAppBar(),
      body: _buildTabBarView(),
    );
  }
}
