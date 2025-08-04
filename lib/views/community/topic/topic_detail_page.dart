import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:aibaba_app/views/community/list/community_list_page.dart';
import 'package:aibaba_app/views/community/topic/topic_detail_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TopicDetailPage extends GetView<TopicDetailPageController> {
  const TopicDetailPage({super.key});

  AppBar _buildAppBar() => CommonAppbar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.white),
        backgroundColor: COLOR.transparent,
      );

  _buildTop() {
    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          ImageView(
            src: controller.communityTopic.value.logo ?? '',
            width: 140.w,
            height: 63.w,
            borderRadius: BorderRadius.circular(3.w),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  controller.communityTopic.value.name ?? '',
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 16.w,
                  ),
                  maxLines: 1,
                ),
                Row(
                  children: <Widget>[
                    Text(
                      '${Utils.numFmtCh(controller.communityTopic.value.postNum ?? 0)}个帖子',
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 12.w,
                      ),
                    ),
                    Text(
                      '${Utils.numFmtCh(controller.communityTopic.value.fakeWatchTimes ?? 0)}浏览',
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 12.w,
                      ),
                    ).marginOnly(left: 10.w),
                  ],
                ).marginOnly(top: 5.w),
              ],
            ).marginOnly(left: 10.w),
          ),
        ],
      ).marginOnly(left: 10.w, right: 10.w);
    });
  }

  _buildTabBar() {
    var selectedColor = COLOR.color_d439fe;
    var unselectedColor = COLOR.color_8e8e93;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w600,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w400,
    );

    return SizedBox(
      height: 24.w,
      child: TabBar(
        controller: controller.tabController,
        isScrollable: false,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        labelPadding: EdgeInsets.symmetric(horizontal: 10.w),
        indicator: const BoxDecoration(),
        indicatorPadding: EdgeInsets.zero,
        overlayColor: MaterialStateProperty.all(COLOR.transparent),
        tabs: const [
          Tab(text: '推荐'),
          Tab(text: '最新'),
          Tab(text: '最热'),
          Tab(text: '精华'),
          Tab(text: '视频'),
        ],
      ),
    ).paddingOnly(top: 15.w, bottom: 10.w);
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: <Widget>[
        CommunityListPage(
          dataType: 6,
          loadType: 5,
          topic: controller.topic.value,
        ),
        CommunityListPage(
          dataType: 7,
          loadType: 1,
          topic: controller.topic.value,
        ),
        CommunityListPage(
          dataType: 8,
          loadType: 2,
          topic: controller.topic.value,
        ),
        CommunityListPage(
          dataType: 9,
          loadType: 3,
          topic: controller.topic.value,
        ),
        CommunityListPage(
          dataType: 10,
          loadType: 4,
          topic: controller.topic.value,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Flex(
        direction: Axis.vertical,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTop(),
          _buildTabBar(),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    );
  }
}
