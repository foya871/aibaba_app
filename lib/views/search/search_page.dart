import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../components/base_refresh/base_refresh_widget.dart'
    show BaseRefreshWidget;
import '../../components/image_view.dart';
import '../../components/short_widget/video_base_cell.dart' show VideoBaseCell;
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import '../../utils/utils.dart';
import '../../utils/widget_utils.dart';
import 'search_page_controller.dart';

class SearchPage extends GetView<SearchPageController> {
  SearchPage({super.key});

  SearchPageController logic = Get.find<SearchPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBarView(),
      body: BaseRefreshWidget(
        logic,
        child: _buildBodyView(),
      ),
    );
  }

  _buildAppBarView() {
    return CommonAppbar(
      titleSpacing: 0,
      title: Container(
        decoration: BoxDecoration(
          color: COLOR.color_3B3B3B,
          borderRadius: BorderRadius.circular(16.w),
        ),
        height: 35.w,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Row(
          children: [
            ImageView(
              src: AppImagePath.app_default_search,
              width: 15.w,
            ),
            Expanded(
                child: Row(
              children: [
                Expanded(
                  child: WidgetUtils.buildTextField(
                      null, 30.w, 14.sp, COLOR.white, "输入搜索内容",
                      controller: controller.searchTextController,
                      backgroundColor: COLOR.transparent,
                      focusNode: controller.inputFocus),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Image.asset(
                    AppImagePath.app_default_upload_delete,
                    width: 15.w,
                  ),
                ).onTap(() => controller.searchTextController.clear()),
              ],
            )),
          ],
        ),
      ),
      actions: [
        Container(
          alignment: Alignment.center,
          height: 35.w,
          padding: EdgeInsets.symmetric(
            horizontal: 18.w,
          ),
          child: Text(
            '搜索',
            style: TextStyle(fontSize: 15.w, color: COLOR.white),
          ),
        ).onTap(() => controller.startToSearch(controller.getSearchKey(), 1)),
      ],
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ImageView(
                  src: AppImagePath.search_search_history_logo,
                  width: 16.w,
                  height: 16.w),
              SizedBox(
                width: 5.w,
              ),
              TextView(text: "搜索记录", color: COLOR.white, fontSize: 16.w),
              const Spacer(),
              ImageView(
                      src: AppImagePath.app_default_upload_delete,
                      width: 16.w,
                      height: 16.w)
                  .onOpaqueTap(
                () => controller.clearHistory(),
              ),
            ],
          ),
          10.verticalSpace,
          _buildSearchHistory(),
          20.verticalSpace,
          Row(
            children: [
              ImageView(
                src: AppImagePath.search_ic_hot,
                width: 15.w,
              ),
              SizedBox(
                width: 5.w,
              ),
              TextView(text: "热点", color: COLOR.white, fontSize: 16.w),
            ],
          ),
          10.verticalSpace,
          Obx(() {
            return ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.hotSpots.length,
              itemBuilder: (context, index) => buildHotVideo(index),
            );
          }),
          10.verticalSpace,
          Row(
            children: [
              ImageView(
                src: AppImagePath.search_ic_video,
                width: 15.w,
              ),
              SizedBox(
                width: 5.w,
              ),
              TextView(text: "热门视频", color: COLOR.white, fontSize: 16.w),
            ],
          ),
          5.verticalSpace,
          _verticalList(),
        ],
      ),
    ).paddingSymmetric(horizontal: 14.w, vertical: 10.w);
  }

  Widget _verticalList() {
    return GetBuilder<SearchPageController>(builder: (controller) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.list1.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 1.3, crossAxisSpacing: 12),
        itemBuilder: (context, index) {
          final item = controller.list1[index];
          return VideoBaseCell.smallOnlyName(video: logic.list1[index]);
        },
      );
    });
  }

  _buildSearchHistory() {
    return Obx(
      () => Wrap(
          spacing: 8.w,
          runSpacing: 10.w,
          alignment: WrapAlignment.start,
          children: controller.history
              .map((e) => buildSearchHistoryItem(e))
              .toList()),
    );
  }

  _buildSearchHotWord() {
    return Obx(() => GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 2,
              crossAxisSpacing: 1,
              mainAxisSpacing: 12),
          itemCount: controller.tags.length,
          itemBuilder: (context, index) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                        height: 35.w,
                        decoration: BoxDecoration(
                            color: COLOR.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20.w)),
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Center(
                          child: TextView(
                            text: controller.tags[index].hotTitle ?? '',
                            color: COLOR.white,
                            fontSize: 12.w,
                          ),
                        )).onOpaqueTap(() {
                      controller.startToSearch(
                          controller.tags[index].hotTitle ?? "", 1);
                    }),
                  ],
                ),
              ],
            ).onOpaqueTap(() {
              controller.startToSearch(controller.tags[index].hotTitle ?? "",
                  controller.tags[index].videoMark ?? 0);
            });
          },
        ));
  }

  Widget buildSearchHistoryItem(String item) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
                height: 27.w,
                decoration: BoxDecoration(
                    color: COLOR.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.w)),
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Center(
                  child: TextView(
                    text: item,
                    color: COLOR.white,
                    fontSize: 12.w,
                  ),
                )).onOpaqueTap(() {
              controller.startToSearch(item, 1);
            }),
          ],
        ),
      ],
    );
  }

  Widget buildHotVideo(int index) {
    var item = controller.hotSpots[index];
    var isHot = index < 3;
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.w),
      child: Row(
        children: [
          Text(
            "${index + 1}",
            style: TextStyle(
                fontSize: 15.w,
                color: isHot ? COLOR.color_F43670 : COLOR.color_8e8e93,
                fontWeight: FontWeight.w900,
                fontStyle: FontStyle.italic),
          ),
          10.horizontalSpace,
          Expanded(
            child: Text(
              item.hotTitle ?? "",
              style: TextStyle(fontSize: 12.sp, color: COLOR.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          20.horizontalSpace,
          if (isHot)
            Image.asset(
              AppImagePath.search_ic_fire,
              width: 15.w,
            ),
          3.horizontalSpace,
          Text("${Utils.numFmt(item.hotValue ?? 0)}播放",
              style: TextStyle(
                  fontSize: 12.sp,
                  color: isHot ? COLOR.color_FF4a78 : COLOR.color_8e8e93)),
        ],
      ),
    ).onOpaqueTap(() {
      //("热词类型：1-视频详情 2-社区详情 3-话题详情 4-标签详情 5-写真详情 6-游戏详情 7-视频合集详情")
      switch (item.hotType) {
        case 1:
          //视频详情
          controller.toVideo(item.associationId ?? 0);
          break;
        case 2:
          //社区详情
          Get.toCommunityDetail(dynamicId: item.associationId);
          break;
        case 3:
          //话题详情
          Get.toTopicDetail(topic: item.associationName ?? '');
          break;
        case 4:
          //标签详情
          Get.toNamed(Routes.homeDetailListPage,
              parameters: {"title": item.associationName ?? ""});
          break;
        case 5:
          //写真详情
          Get.toPortrayDetail(portrayId: item.associationId ?? 0);
          break;
        case 6:
          //游戏详情
          Get.toGameDetail(gameId: item.associationId ?? 0);
          break;
        case 7:
          //视频合集详情
          Get.toNamed(Routes.collection, arguments: item.associationId);
          break;
      }
    });
  }
}
