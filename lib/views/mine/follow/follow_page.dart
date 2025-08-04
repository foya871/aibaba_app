import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../components/text_view.dart';
import '../../../../utils/color.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/mine/fans_follower_model.dart';
import 'follow_page_controller.dart';

class FollowPage extends GetView<FollowPageController> {
  const FollowPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: const Text("我的关注")),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
        controller: controller.refreshController,
        refreshOnStart: true,
        onRefresh: () async {
          controller.getHttpData(isRefresh: true);
        },
        onLoad: () async {
          controller.getHttpData(isRefresh: false);
        },
        child: PagedListView.separated(
          pagingController: controller.pagingController,
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
          builderDelegate: PagedChildBuilderDelegate<FansFollowerModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) => _buildItemView(value),
          ),
          separatorBuilder: (context, index) => 10.verticalSpace,
        ));
  }

  _buildItemView(FansFollowerModel item) {
    var isAttention = (item.attention ?? false).obs;
    return Row(
      children: [
        ImageView(
          src: item.logo ?? "",
          width: 50.w,
          height: 50.w,
          borderRadius: BorderRadius.circular(25.w),
          defaultPlace: AppImagePath.app_default_avatar,
        ).onOpaqueTap(() => Get.toBloggerDetail(userId: item.userId ?? 0)),
        10.horizontalSpace,
        TextView(
          text: item.nickName ?? "",
          fontSize: 14.w,
          color: COLOR.white,
        ),
        10.verticalSpace,
        const Spacer(),
        10.horizontalSpace,
        Obx(() => AppBgView(
              width: 55.w,
              height: 24.w,
              radius: 12.w,
              backgroundColor: isAttention.value
                  ? COLOR.transparent
                  : COLOR.themeSelectedColor,
              border: Border.all(
                  color: isAttention.value
                      ? COLOR.themeSelectedColor
                      : COLOR.transparent,
                  width: 0.5),
              text: isAttention.value ? "已关注" : "关注",
              textSize: 12.w,
              textColor:
                  isAttention.value ? COLOR.themeSelectedColor : COLOR.white,
              onTap: () {
                Api.followOrUnfollow(
                        toUserId: item.userId ?? 0,
                        isAttention: isAttention.value)
                    .then((response) {
                  if (response) {
                    isAttention.value = !isAttention.value;
                  }
                });
              },
            )),
      ],
    );
  }
}
