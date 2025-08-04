import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/base_page/base_error_widget.dart';
import 'package:aibaba_app/components/base_page/base_loading_widget.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/app_bar/app_bar_view.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/components/page_chapter/chapter_selector.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/logger.dart';
import 'package:aibaba_app/views/novel/novel_content_page_controller.dart';
import 'novel_catalog_dialog_view.dart';

class NovelContentPage extends GetView<NovelContentPageController> {
  const NovelContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: controller.obx(
        (_) => Container(
          decoration: BoxDecoration(
            color: COLOR.scaffoldBg,
          ),
          child: _buildBodyView(),
        ),
        onLoading: const BaseLoadingWidget(),
        onError: (e) => BaseErrorWidget(onTap: controller.fetchData()),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      // floatingActionButton: _buildBottomView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        CommonAppbar(
          backgroundColor: COLOR.scaffoldBg,
          title: Obx(() => TextView(
              color: COLOR.white,
              fontSize: 17.w,
              text: controller.novelChaptersDetailsModel.value.chapterTitle ??
                  "")),
          iconTheme: IconThemeData(
            color: Colors.white, // 设置返回箭头颜色为黑色
          ),
        ),
        Expanded(
            child: Obx(
          () => ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              controller: controller.novelContentScrollController,
              itemCount: controller.novelContents.length,
              itemBuilder: (context, index) {
                return TextView(
                  text: controller.novelContents[index],
                  color: COLOR.white,
                  fontSize: 15.w,
                  textAlign: TextAlign.start,
                );
              }),
        )),
        _buildBottomView(),
      ],
    );
  }

  _buildBottomView() {
    return Container(
      height: 50.w,
      color: COLOR.color_2D2D2D,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: AppBgView(
              height: 34.w,
              radius: 17.w,
              backgroundColor: COLOR.color_444444,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              onTap: () {
                Get.bottomSheet(
                  isScrollControlled: true,
                  NovelCatalogDialogView(
                    chapters: controller.chapters,
                    currentChapterIndex: controller.currentChapter.value,
                    onTapItem: (index) {
                      if (!controller.checkIsVIPCanRead(index)) {
                        return;
                      }
                      controller.currentChapter.value = index;
                      Get.back();
                      controller.getNovelChapterDetails();
                    },
                  ),
                );
              },
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => controller.lastChapter(),
                    child: Icon(
                      Icons.arrow_left_outlined,
                      size: 20.w,
                      color: COLOR.white,
                    ),
                  ),
                  Expanded(
                    child: TextView(
                      text: '目录',
                      color: COLOR.white,
                      fontSize: 12.w,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => controller.nextChapter(),
                    child: Icon(
                      Icons.arrow_right_outlined,
                      size: 20.w,
                      color: COLOR.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          12.horizontalSpace,
          Expanded(
            flex: 1,
            child: Obx(() => controller.novelChaptersDetailsModel.value.isNull
                ? const SizedBox.shrink()
                : AppBgView(
                    height: 34.w,
                    radius: 17.w,
                    backgroundColor: COLOR.color_444444,
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    onTap: () {
                      Get.toNovelComments(
                          dynamicId: controller
                                  .novelChaptersDetailsModel.value.chapterId ??
                              0);
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ImageView(
                          src: AppImagePath.short_comment,
                          width: 16.w,
                          height: 16.w,
                        ),
                        5.horizontalSpace,
                        TextView(
                          text: Utils.numFmt(controller
                                  .novelChaptersDetailsModel.value.commentNum ??
                              0),
                          fontSize: 12.w,
                          color: COLOR.color_8e8e93,
                        ),
                      ],
                    ),
                  )),
          ),
          12.horizontalSpace,
          Expanded(
            flex: 1,
            child: AppBgView(
              height: 34.w,
              radius: 17.w,
              onTap: () {
                controller.likeOrCancel(
                    controller.novelDetails.value.isLike ?? false);
              },
              backgroundColor: COLOR.color_444444,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Obx(() => ImageView(
                        src: controller.novelDetails.value.isLike ?? false
                            ? AppImagePath.portray_icon_like_selected
                            : AppImagePath.portray_icon_like_normal,
                        width: 16.w,
                        height: 16.w,
                      )),
                  5.horizontalSpace,
                  Obx(() => TextView(
                        text: Utils.numFmt(
                            controller.novelDetails.value.fakeLikes ?? 0),
                        fontSize: 12.w,
                        color: COLOR.color_8e8e93,
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  showCatalogView() {
    return Container(
      width: double.infinity,
      height: Get.height * 0.45,
      decoration: BoxDecoration(
        color: COLOR.color_13141F,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.w),
          topRight: Radius.circular(12.w),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Center(
                child: TextView(
                  text: "目录",
                  fontSize: 16.w,
                  color: COLOR.white,
                ),
              ),
              Positioned(
                right: 25.w,
                child: Icon(
                  Icons.close,
                  size: 24.w,
                  color: COLOR.white,
                ).onTap(() {
                  Get.back();
                }),
              ),
            ],
          ).marginTop(10.w),
          15.verticalSpace,
          Expanded(
            child: Obx(
              () => _buildChapterSelector(),
            ),
          ),
          30.verticalSpace,
        ],
      ),
    );
  }

  _buildChapterSelector() {
    return controller.chapters.isEmpty
        ? const NoData()
        : ChapterSelector(
            chapterCount: controller.chapters.length,
            selectedIndex: controller.currentChapter.value,
            onChapterSelected: (index) {
              logger.d("ChapterSelector onChapterSelected $index");
              Get.back();
              if (!controller.checkIsVIPCanRead(index)) {
                return;
              }
              controller.setChapterIndexAndLoad(index);
            },
          );
  }

  _buildItemButtonViewLeft({
    required String title,
    Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          width: 50.w,
          height: 40.w,
          alignment: Alignment.center,
          child: Row(
            children: [
              IconButton(
                  onPressed: onTap,
                  icon: Icon(Icons.skip_previous,
                      color: COLOR.black, size: 18.w)),
              TextView(
                text: title,
                fontSize: 15.w,
                color: COLOR.black,
              ),
            ],
          )),
    );
  }

  _buildItemButtonViewRight({
    required String title,
    Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          width: 50.w,
          height: 40.w,
          alignment: Alignment.center,
          child: Row(
            children: [
              TextView(
                text: title,
                fontSize: 15.w,
                color: COLOR.black,
              ),
              IconButton(
                icon: Icon(Icons.skip_next, color: COLOR.black, size: 18.w),
                onPressed: onTap,
              )
            ],
          )),
    );
  }

  _buildItemButtonView({
    required String title,
    Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          width: 50.w,
          height: 40.w,
          alignment: Alignment.center,
          child: Row(
            children: [
              IconButton(
                  icon: Icon(Icons.menu, color: COLOR.black, size: 18.w),
                  onPressed: onTap),
              TextView(
                text: title,
                fontSize: 14.w,
                color: COLOR.black,
              ),
            ],
          )),
    );
  }
}
