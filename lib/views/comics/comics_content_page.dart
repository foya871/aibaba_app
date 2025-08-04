import 'package:aibaba_app/components/base_page/base_error_widget.dart';
import 'package:aibaba_app/components/base_page/base_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';

import '../../components/app_bar/common_appbar.dart';
import 'comics_content_page_controller.dart';
import 'commic_menu.dart';

class ComicsContentPage extends GetView<ComicsContentPageController> {
  const ComicsContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
        backgroundColor: COLOR.transparent, // 修改背景色为透明
        title: Obx(() => Text(controller.chapter.value.chapterTitle ?? "漫画内容")),
        actions: [
          IconButton(
            icon: ImageView(
              src: AppImagePath.short_share,
              width: 24.w,
              height: 24.w,
            ),
            onPressed: () => Get.toShare(),
          ),
        ],
      ),
      body: controller.obx(
        (_) => _buildBodyView(),
        onLoading: const BaseLoadingWidget(),
        onError: (e) => BaseErrorWidget(onTap: controller.fetchData()),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      // floatingActionButton: _buildBottomView(),
    );

    //   Scaffold(
    //   backgroundColor: COLOR.transparent,
    //   appBar: AppBar(
    //     backgroundColor: COLOR.transparent, // 修改背景色为透明
    //     title: Obx(() =>
    //         Text(controller.chapter.value.chapterTitle ?? "漫画内容")),
    //     actions: [
    //       IconButton(
    //         icon: ImageView(
    //           src: AppImagePath.short_share,
    //           width: 24.w,
    //           height: 24.w,
    //         ),
    //         onPressed: () => Get.toShare(),
    //       ),
    //     ],
    //   ),
    //   body: _buildBodyView(),
    // );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: Obx(() => ListView.builder(
                controller: controller.scrollController,
                itemCount: controller.imgList.length,
                itemBuilder: (_, index) {
                  return ImageView(
                    src: controller.imgList[index],
                    width: double.infinity,
                  );
                },
              )),
        ),
        _buildBottomView(),
      ],
    );
  }

  _buildBottomView() {
    return Container(
      height: 50.w,
      color: COLOR.black.withValues(alpha: 0.7),
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: AppBgView(
              height: 34.w,
              radius: 17.w,
              backgroundColor: COLOR.black,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              onTap: () {
                Get.bottomSheet(
                  ComicMenuPage(
                    comicsBook: controller.comics.value,
                    onChapterSelected: (index, chapter) {
                      Get.back();
                      controller.fetchChapterDetail(index);
                    },
                  ),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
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
                      maxLines: 1,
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
            child: Obx(() => controller.chapterModel.value.isNull
                ? Container()
                : AppBgView(
                    height: 34.w,
                    radius: 17.w,
                    onTap: () {
                      Get.toCommicComments(
                          dynamicId:
                              controller.chapterModel.value.comicsId ?? 0,
                          isLike: controller.chapterModel.value.isLike == true
                              ? '1'
                              : '0',
                          likeNum: controller.chapterModel.value.fakeLikes
                              .toString());
                    },
                    backgroundColor: COLOR.black,
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ImageView(
                          src: AppImagePath.short_comment,
                          width: 16.w,
                          height: 16.w,
                        ),
                        5.horizontalSpace,
                        Obx(() => TextView(
                              text: Utils.numFmt(
                                  controller.chapterModel.value.commentNum ??
                                      0),
                              fontSize: 12.w,
                              color: COLOR.color_8e8e93,
                            )),
                      ],
                    ),
                  )),
          ),
          12.horizontalSpace,
          Expanded(
            flex: 1,
            child: Obx(() => controller.chapterModel.value.isNull
                ? const SizedBox.shrink()
                : AppBgView(
                    height: 34.w,
                    radius: 17.w,
                    backgroundColor: COLOR.black,
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    onTap: () {
                      controller
                          .likeOrCancel(controller.comics.value.isLike == true);
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Obx(() => ImageView(
                              src: controller.comics.value.isLike ?? false
                                  ? AppImagePath.novel_collected
                                  : AppImagePath.novel_collect,
                              width: 16.w,
                              height: 16.w,
                            )),
                        5.horizontalSpace,
                        TextView(
                          text: Utils.numFmt(
                              controller.comics.value.fakeLikes ?? 0),
                          fontSize: 12.w,
                          color: COLOR.color_8e8e93,
                        ),
                      ],
                    ),
                  )),
          ),
        ],
      ),
    );
  }

  showCatalogView() {
    return Container(
      width: double.infinity,
      height: Get.height * 0.7,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.w),
          topRight: Radius.circular(12.w),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.verticalSpace,
          TextView(
            text: "目录",
            fontSize: 18.w,
            color: COLOR.black,
          ),
          15.verticalSpace,
          Expanded(
            child: ListView.separated(
              itemCount: controller.chapters.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                final item = controller.chapters[index];
                return SizedBox(
                  height: 76.w,
                  child: Row(
                    children: [
                      ImageView(
                        src: item.coverImg ?? '',
                        width: 136.w,
                        height: 76.w,
                        borderRadius: BorderRadius.circular(5.w),
                      ),
                      10.horizontalSpace,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextView(
                              text: "${item.chapterTitle}",
                              fontSize: 15.w,
                              color: COLOR.black,
                            ),
                            const Spacer(),
                            TextView(
                              text: Utils.dateFmtWith(item.createdAt ?? ""),
                              fontSize: 11.w,
                              color: COLOR.color_666666,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).onOpaqueTap(() {
                  controller.chapter.value = item;
                  controller.getChapterDetail(item.chapterId ?? 0);
                  controller.scrollController.jumpTo(0);
                  Get.back();
                });
              },
              separatorBuilder: (context, index) => 10.verticalSpace,
            ),
          ),
          30.verticalSpace,
        ],
      ),
    );
  }
}
