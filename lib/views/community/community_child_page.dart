import 'package:aibaba_app/assets/styles.dart';
import 'package:aibaba_app/components/ad_banner/ad_banner.dart';
import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:aibaba_app/views/community/community_page_controller.dart';
import 'package:aibaba_app/views/community/list/community_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityChildPage extends GetView<CommunityPageController> {
  const CommunityChildPage({super.key});

  _buildTopic() {
    return Obx(() {
      return controller.topics.isNotEmpty
          ? Wrap(
              spacing: 10.w,
              runSpacing: 10.w,
              children: controller.topics.asMap().entries.map((e) {
                var topic = e.value;
                return Stack(
                  children: <Widget>[
                    ImageView(
                      src: topic.backgroundImg ?? '',
                      width: ((ScreenUtil().screenWidth - 40.w) / 3),
                      height: 50.w,
                      borderRadius: Styles.borderRadius.m,
                    ),
                    Positioned(
                      top: 0,
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Image.asset(
                        AppImagePath.community_topic_shadow,
                        width: ((ScreenUtil().screenWidth - 40.w) / 3),
                        height: 50.w,
                        fit: BoxFit.fill,
                      ),
                    ),
                    Positioned(
                      top: 0,
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Text(
                              topic.name ?? '',
                              style: TextStyle(
                                color: COLOR.white,
                                fontSize: 13.w,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '${Utils.numFmtCh(topic.postNum ?? 0)}个帖子',
                              style: TextStyle(
                                color: COLOR.color_cecece,
                                fontSize: 12.w,
                              ),
                            ).marginOnly(top: 1.w),
                          ],
                        ),
                      ),
                    ),
                  ],
                ).onOpaqueTap(() {
                  Get.toTopicDetail(topic: topic.name ?? '');
                });
              }).toList(),
            ).marginOnly(left: 10.w).sliver
          : const SizedBox.shrink().sliver;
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
        controller: controller.childTabController,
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
    ).paddingOnly(top: 15.w, bottom: 10.w).sliver;
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.childTabController,
      children: const <Widget>[
        CommunityListPage(
          dataType: 1,
          loadType: 5,
        ),
        CommunityListPage(
          dataType: 2,
          loadType: 1,
        ),
        CommunityListPage(
          dataType: 3,
          loadType: 2,
        ),
        CommunityListPage(
          dataType: 4,
          loadType: 3,
        ),
        CommunityListPage(
          dataType: 5,
          loadType: 4,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              Container(
                color: const Color(0xff2d2d2d),
                child: Column(
                  children: [
                    AdBanner.index(),
                    10.verticalSpaceFromWidth,
                  ],
                ),
              ).sliverBox,
              10.verticalSpaceFromWidth.sliverBox,
              _buildTopic(),
              _buildTabBar(),
            ];
          },
          body: _buildTabBarView(),
        ),
        Positioned(
          right: 10.w,
          bottom: 10.w,
          child: Image.asset(
            AppImagePath.community_release,
            width: 49.w,
            height: 49.w,
          ).onOpaqueTap(() {
            final user = Get.find<UserService>().user;
            if (user.vipType == 0) {
              showToOpenVipDialog(Get.context!);
              return;
            }
            Get.toCommunityRelease();
          }),
        ),
      ],
    );
  }
}
