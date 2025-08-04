import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../utils/color.dart';
import 'home_common/home_common_page.dart';
import 'home_controller.dart';

class HomeVideoPage extends StatelessWidget {
  final HomePageController controller;

  const HomeVideoPage(this.controller);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildAppTabBar(context),
        Expanded(
          child: _buildTabBarView(),
        )
      ],
    );
  }

  _buildAppTabBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Obx(
            () => controller.stations.value.isEmpty
                ? const SizedBox.shrink()
                : Container(
                    color: const Color(0xff2d2d2d),
                    child: TabBar(
                      isScrollable: true,
                      controller: controller.tabController,
                      dividerColor: Colors.transparent,
                      tabAlignment: TabAlignment.start,
                      indicatorColor: COLOR.themeSelectedColor,
                      labelColor: COLOR.white,
                      indicatorPadding: EdgeInsets.only(bottom: 5.w),
                      unselectedLabelColor: COLOR.white.withValues(alpha: 0.5),
                      labelStyle: TextStyle(fontSize: 15.w),
                      unselectedLabelStyle: TextStyle(fontSize: 15.w),
                      tabs: controller.stations.value
                          .map((e) => Tab(
                                text: e.classifyTitle,
                              ))
                          .toList(),
                    ),
                  ),
          ),
        ),
        // ImageView(
        //   src: AppImagePath.home_right_menu_icon,
        //   width: 20.r,
        // ).onOpaqueTap(
        //     () => _showHalfScreenDialog(context)), // 调用 _openDrawer 打开抽屉
        // 15.horizontalSpace,
      ],
    );
  }

  Widget _buildTabBarView() {
    return Obx(() {
      if (controller.stations.value.isEmpty) return Container();
      return TabBarView(
          controller: controller.tabController,
          children: controller.stations.value.map((e) {
            return HomeCommonPage(model: e).keepAlive;
          }).toList());
    });
  }
}
