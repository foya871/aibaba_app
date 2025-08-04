import 'package:aibaba_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/views/community/community_page_controller.dart';
import 'package:aibaba_app/views/portray/portray_child_page.dart';
import 'package:aibaba_app/views/portray/portray_recommend_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PortrayPage extends GetView<CommunityPageController> {
  const PortrayPage({super.key});

  _buildTabBar() {
    var selectedColor = COLOR.white;
    var unselectedColor = COLOR.color_8e8e93;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w500,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w400,
    );

    return Container(
      height: 28.w,
      color: const Color(0xff2d2d2d),
      child: TabBar(
        controller: controller.portrayTabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        labelPadding: EdgeInsets.symmetric(horizontal: 10.w),
        indicator: EasyFixedIndicator(
          color: COLOR.color_d439fe,
          width: 10.w,
          height: 3.w,
          borderRadius: BorderRadius.circular(3.w),
        ),
        indicatorPadding: EdgeInsets.zero,
        overlayColor: MaterialStateProperty.all(COLOR.transparent),
        tabs: controller.photographTabs.asMap().entries.map((e) {
          var model = e.value;
          return Tab(
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(model.title ?? ''),
            ),
          );
        }).toList(),
      ),
    );
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.portrayTabController,
      children: controller.photographTabs.map((v) {
        return initTemplate(
          v.classId ?? 0,
          v.title ?? '',
        );
      }).toList(),
    );
  }

  Widget initTemplate(int classId, String title) {
    return title.contains('热门推荐')
        ? const PortrayRecommendPage()
        : PortrayChildPage(classId: classId);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Obx(() {
          return controller.photographTabs.isNotEmpty
              ? _buildTabBar()
              : const SizedBox.shrink();
        }),
        Expanded(
          child: Obx(() {
            return controller.photographTabs.isNotEmpty
                ? _buildTabBarView()
                : const SizedBox.shrink();
          }),
        ),
      ],
    );
  }
}
