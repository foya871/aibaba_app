import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../../components/no_more/no_data.dart';
import '../../components/base_page/base_error_widget.dart';
import '../../components/base_page/base_loading_widget.dart';
import '../../components/image_view.dart';
import '../../components/novel_cell.dart';
import '../../components/page_chapter/chapter_selector.dart';
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import '../../utils/extension.dart';
import '../../utils/logger.dart';
import 'novel_audio_player.dart';
import 'novel_detail_voice_page_controller.dart';

class NovelDetialsVoiceDetailsPage
    extends GetWidget<NovelDetailVoicePageController> {
  const NovelDetialsVoiceDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: controller.obx(
        (_) => _buildBodyView(),
        onLoading: const BaseLoadingWidget(),
        onError: (_) => BaseErrorWidget(onTap: controller.fetchDetail),
      ),
    );
  }

  _buildBodyView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonAppbar(
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: COLOR.white,
            ),
            onPressed: () => Get.back(),
          ),
          actions: [],
          flexibleSpace: _buildHeadView(),
        ),
        // 15.verticalSpace,
        // _buildTagListView(),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                10.verticalSpace,
                TextView(
                  text: "详情",
                  fontSize: 15.w,
                  color: COLOR.white,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.left, // 新增：设置文本靠左对齐
                ).marginHorizontal(15.w),
                _buildInfoView(),
                10.verticalSpace,
                Row(
                  children: [
                    TextView(
                      text: "小说章节",
                      fontSize: 15.w,
                      color: COLOR.white,
                      fontWeight: FontWeight.w500,
                    ),
                    const Spacer(),
                    TextView(
                      text: "全部章节 >",
                      fontSize: 12.w,
                      color: COLOR.white,
                      fontWeight: FontWeight.w500,
                    ).onTap(() {
                      Get.bottomSheet(
                        showCatalogView(),
                      );
                    }),
                  ],
                ).marginHorizontal(15.w),
                Container(
                  margin: const EdgeInsets.only(bottom: 20.0, top: 10.0),
                  child: _buildCatalogView(),
                ),
                TextView(
                  text: "相关推荐",
                  fontSize: 15.w,
                  color: COLOR.white,
                  fontWeight: FontWeight.w500,
                ).marginHorizontal(15.w),
                10.verticalSpace,
                _buildRecommendView(),
              ],
            ),
          ),
        ),
        _buildBottomAudioBox(),
      ],
    );
  }

  Widget _buildBottomAudioBox() => NovelAudioPlayer(
        controller: controller.audioPlayerController,
        onTapPrev: controller.onSkipPrev,
        onTapNext: controller.onSkipNext,
        onCompleted: controller.onCompleted,
        playChecker: controller.playChecker,
        seekChecker: controller.seekChecker,
      );

  _buildHeadView() {
    return SizedBox(
      height: 306.w + kToolbarHeight,
      child: Column(
        children: [
          // Obx(() => ImageView(
          //       src: controller.novelDetail.value.backImg ?? "",
          //       width: 106.w,
          //       height: 140.w,
          //       fit: BoxFit.cover,
          //     )),
          (20.w + kToolbarHeight).verticalSpace,
          ImageView(
            src: controller.novelDetail.backImg ?? "",
            width: 106.w,
            height: 140.w,
            fit: BoxFit.cover,
            borderRadius: BorderRadius.circular(5.w),
          ),
          8.verticalSpaceFromWidth,

          Column(
            children: [
              TextView(
                text: (controller.novelDetail.fictionTitle ?? "").trim(),
                fontSize: 18.w,
                color: COLOR.white,
                fontWeight: FontWeight.w600,
              ),
              TextView(
                text: (controller.novelDetail.end == true
                        ? "已完结-共${controller.novelDetail.chapterNewNum}话"
                        : "连载中-更新至${controller.novelDetail.chapterNewNum}话")
                    .trim(),
                fontSize: 12.w,
                color: COLOR.white_60,
                fontWeight: FontWeight.w600,
              )
            ],
          ),

          Container(
              margin: EdgeInsets.symmetric(vertical: 20.w), // 设置上下边距为20dp
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {
                      // 处理喜欢/取消喜欢事件
                      controller.likeOrCancel(controller.novelDetail.isLike!);
                    },
                    child: _buildBottomItem(
                        controller.novelDetail.isLike == true
                            ? AppImagePath.novel_like
                            : AppImagePath.novel_unlike,
                        controller.novelDetail.fakeLikes ?? 0),
                  ),
                  GestureDetector(
                    onTap: () {
                      // 处理喜欢/取消喜欢事件
                      controller
                          .collectOrCancel(controller.novelDetail.isFavorite!);
                    },
                    child: _buildBottomItem(
                        controller.novelDetail.isFavorite == true
                            ? AppImagePath.novel_collected
                            : AppImagePath.novel_collect,
                        controller.novelDetail.fakeFavorite ?? 0),
                  ),
                  GestureDetector(
                    onTap: () {
                      // 处理分享事件
                      Get.toShare();
                    },
                    child: _buildBottomItem(AppImagePath.novel_share,
                        controller.novelDetail.fakeShareNum ?? 0),
                  )
                ],
              )),
        ],
      ),
    );

    /*return SizedBox(
      height: 180.w + kToolbarHeight,
      child: Stack(
        children: [
          // 背景图片
          Obx(() => Positioned(
                top: 20.w + kToolbarHeight,
                left: 14.w,
                child: ImageView(
                  src: controller.comics.value.backImg ?? "",
                  width: 106.w,
                  height: 140.w,
                  fit: BoxFit.cover,
                ),
              )),

          // 标题
          Obx(
            () => Positioned(
              top: 52.w + kToolbarHeight,
              left: 14.w + 106.w + 12.w,
              child: Column(
                children: [
                  TextView(
                    text: (controller.comics.value.comicsTitle ?? "").trim(),
                    fontSize: 18.w,
                    color: COLOR.white,
                    fontWeight: FontWeight.w600,
                  ),
                  TextView(
                    text: (controller.comics.value.comicsTitle ?? "").trim(),
                    fontSize: 18.w,
                    color: COLOR.white,
                    fontWeight: FontWeight.w600,
                  )
                ],
              ),
            ),
          ),

          // 底部操作栏
          Positioned(
            bottom: 20.w,
            left: 14.w + 106.w + 12.w,
            right: 14.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildBottomItem(
                    "喜欢", */ /*controller.comics.value.likeCount ?? */ /* 0),
                _buildBottomItem(
                    "收藏", */ /*controller.comics.value.collectCount ??*/ /* 0),
                _buildBottomItem(
                    "分享", */ /*controller.comics.value.shareCount ?? */ /* 0),
              ],
            ),
          ),
        ],
      ),
    );*/
  }

  // 修改方法：底部操作项，将 TextView 替换为 Icon
  _buildBottomItem(String imagePath, int count) {
    return Row(
      children: [
        ImageView(
          src: imagePath,
          width: 26.w,
          height: 26.w,
        ),
        3.horizontalSpace,
        TextView(
          text: count.toString(),
          fontSize: 12.w,
          color: COLOR.white,
        ),
      ],
    );
  }

  _buildInfoView() {
    return TextView(
      text: controller.novelDetail.info ?? '',
      fontSize: 12.w,
      color: COLOR.white,
      textAlign: TextAlign.start,
    ).marginHorizontal(15.w);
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
            selectedIndex: controller.curChapterIndex.value,
            onChapterSelected: (index) {
              logger.d("ChapterSelector onChapterSelected $index");
              Get.back();
              controller.loadChapterIndex(index);
            },
          );
  }

  ///目录
  _buildCatalogView() {
    return Align(
      alignment: Alignment.centerLeft,
      child: SizedBox(
          height: 36.w,
          child: controller.chapters.isNotEmpty
              ? ListView.separated(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => 10.horizontalSpace,
                  itemCount: controller.chapters.length,
                  itemBuilder: (context, index) {
                    return Obx(() => Container(
                          width: 45.w,
                          height: 36.w,
                          decoration: BoxDecoration(
                            color: controller.curChapterIndex.value == index
                                ? COLOR.themeSelectedColor
                                : COLOR.white_10,
                            borderRadius: BorderRadius.circular(10.w),
                          ),
                          child: Center(
                            child: TextView(
                              text: "${index + 1}",
                              fontSize: 14.w,
                              color: COLOR.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ).onOpaqueTap(() {
                          logger.i("click chapter index:$index");
                          controller.loadChapterIndex(index);
                        }));
                  },
                ).marginHorizontal(15.w)
              : const SizedBox.shrink()),
    );
  }

  ///推荐
  _buildRecommendView() {
    return controller.recommends.isNotEmpty
        ? GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 10.w,
              childAspectRatio: 0.58,
            ),
            itemCount: controller.recommends.length,
            itemBuilder: (context, index) => NovelCell(
              novel: controller.recommends[index],
              isAudio: true,
              onTap: () {
                final id = controller.recommends[index].fictionId!;
                controller.resetFictionId(id);
              },
            ),
          )
        : const NoData();
  }
}
