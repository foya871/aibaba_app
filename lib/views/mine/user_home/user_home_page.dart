import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../model/community/community_model.dart';
import '../../community/list/community_cell.dart';
import 'user_home_page_controller.dart';

class UserHomePage extends GetView<UserHomePageController> {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBodyViews(),
    );
  }

  _buildBodyViews() {
    return EasyRefresh.builder(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(isRefresh: true);
      },
      onLoad: () async {
        controller.getHttpData(isRefresh: false);
      },
      childBuilder: (context, physics) {
        return NestedScrollView(
            headerSliverBuilder: (context, iss) {
              return [
                const SliverAppBar(pinned: true),
                SliverToBoxAdapter(child: _buildUserInfoView())
              ];
            },
            body: _buildDynamicView(physics));
      },
    );
  }

  _buildUserInfoView() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 70.w,
          height: 82.w,
          child: Obx(() => Stack(
                alignment: Alignment.topCenter,
                children: [
                  ImageView(
                    src: controller.userInfo.value.logo ?? '',
                    width: 70.w,
                    height: 70.w,
                    borderRadius: BorderRadius.circular(35.w),
                    defaultPlace: AppImagePath.app_default_avatar,
                  ),
                  Positioned(
                    bottom: 0,
                    child: AppBgView(
                      width: 55.w,
                      height: 24.w,
                      radius: 12.w,
                      backgroundColor: COLOR.themeSelectedColor,
                      text: controller.userInfo.value.attention == true
                          ? '已关注'
                          : '+ 关注',
                      textColor: COLOR.white,
                      textSize: 12.w,
                    ),
                  ),
                ],
              )),
        ),
        Obx(() => TextView(
              text: controller.userInfo.value.nickName ?? '',
              fontSize: 18.w,
              color: COLOR.white,
              fontWeight: FontWeight.w500,
            )),
        5.verticalSpace,
        Obx(() => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildUserInfoItemView(
                    controller.userInfo.value.workNum ?? 0, '作品'),
                40.horizontalSpace,
                _buildUserInfoItemView(
                    controller.userInfo.value.likedNum ?? 0, '点赞'),
                40.horizontalSpace,
                _buildUserInfoItemView(controller.userInfo.value.bu ?? 0, '粉丝'),
              ],
            )),
      ],
    );
  }

  _buildUserInfoItemView(int count, String title) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextView(
          text: Utils.numFmt(count),
          fontSize: 18.w,
          color: COLOR.color_cea3ff,
        ),
        5.verticalSpace,
        TextView(
          text: title,
          fontSize: 12.w,
          color: COLOR.color_8e8e93,
        ),
      ],
    );
  }

  _buildDynamicView(ScrollPhysics physics) {
    return PagedListView.separated(
      pagingController: controller.pagingController,
      physics: physics,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) =>
            CommunityCell(model: value, isUser: false),
      ),
      separatorBuilder: (context, index) => 15.verticalSpace,
    );
  }
}
