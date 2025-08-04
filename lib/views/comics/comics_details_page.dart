import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/base_page/base_error_widget.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/comics_cell.dart';
import '../../../components/no_more/no_data.dart';
import '../../components/app_bar/common_appbar.dart';
import '../../components/base_page/base_loading_widget.dart';
import '../../components/text_view.dart';
import 'comics_details_page_controller.dart';
import 'commic_menu.dart';

class ComicsDetailsPage extends GetWidget<ComicsDetailsPageController> {
  const ComicsDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: controller.obx(
        (_) => SafeArea(child: _buildBodyView()),
        onLoading: const BaseLoadingWidget(),
        onError: (e) => BaseErrorWidget(onTap: controller.fetchData()),
      ),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
            child: SingleChildScrollView(
          child: Column(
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
                flexibleSpace: _buildHeadView(),
              ),
              15.verticalSpace,
              _buildTagListView(),
              _buildInfoView().marginTop(10.w),
              10.verticalSpace,
              TextView(
                text: "目录",
                fontSize: 15.w,
                color: COLOR.white,
                fontWeight: FontWeight.w500,
              ).marginHorizontal(15.w),
              5.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: _buildCatalogChapterView(),
              ),
              5.verticalSpace,
              _buildCatalogView(),
              Center(
                child: AppBgView(
                  width: 165.w,
                  height: 33.w,
                  radius: 17.w,
                  backgroundColor: COLOR.color_2D2D2D,
                  child: TextView(
                    text: "展开目录",
                    fontSize: 15.w,
                    color: COLOR.color_8e8e93,
                    fontWeight: FontWeight.w500,
                  ).marginHorizontal(15.w),
                ),
              ).onTap(() {
                Get.bottomSheet(
                  ComicMenuPage(
                      comicsBook: controller.comics.value,
                      onChapterSelected: (index, chapter) {
                        controller.showComicsContentByIndex(index, chapter);
                      },
                      onLikeTapped: (index, chapter) {}),
                );
              }),
              10.verticalSpaceFromWidth,
              TextView(
                text: "站长推荐",
                fontSize: 15.w,
                color: COLOR.white,
                fontWeight: FontWeight.w500,
              ).marginHorizontal(15.w),
              5.verticalSpace,
              _buildRecommendView(),
            ],
          ),
        )),
        Container(
          height: 50.w,
          color: COLOR.color_2D2D2D,
          child: Row(
            children: [
              Expanded(
                  child: Obx(
                () => (controller.chapters.isNotEmpty &&
                        controller.chapters.first.chapterTitle != null &&
                        controller.chapters.first.chapterTitle!.isNotEmpty)
                    ? TextView(
                        text: controller.chapters.first.chapterTitle ?? "",
                        fontSize: 12.w,
                        color: COLOR.white,
                      ).paddingLeft(15.w)
                    : const SizedBox.shrink(),
              )),
              AppBgView(
                width: 120.w,
                backgroundColor: COLOR.themeSelectedColor,
                onTap: () =>
                    controller.showComicsContent(controller.chapters.first),
                child: TextView(
                  text: "开始阅读",
                  fontSize: 15.w,
                  color: COLOR.white,
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  _buildHeadView() {
    return SizedBox(
      height: 180.w + kToolbarHeight,
      child: Stack(
        children: [
          Obx(() => ImageView(
                src: controller.comics.value.backImg ?? "",
                width: double.infinity,
                height: 180.w + kToolbarHeight,
                fit: BoxFit.cover,
              )),
          Container(
            width: Get.width,
            height: 180.w + kToolbarHeight,
            decoration: const BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xff1f1f1f)])),
          ),
          Positioned(
              left: 15.w,
              right: 15.w,
              bottom: 10.w,
              child: Obx(() => Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextView(
                              text: (controller.comics.value.comicsTitle ?? "")
                                  .trim(),
                              fontSize: 18.w,
                              color: COLOR.white,
                              fontWeight: FontWeight.w600,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextView(
                                  text: controller.comics.value.isEnd == true
                                      ? "完结"
                                      : "连载中",
                                  fontSize: 15.w,
                                  color: COLOR.themeSelectedColor,
                                  fontWeight: FontWeight.w600,
                                ),
                                20.horizontalSpace,
                                TextView(
                                  text: "观看",
                                  fontSize: 13.w,
                                  color: COLOR.white,
                                ),
                                5.horizontalSpace,
                                TextView(
                                  text: Utils.numFmt(
                                      controller.comics.value.fakeWatchTimes ??
                                          0),
                                  fontSize: 15.w,
                                  color: COLOR.white,
                                  fontWeight: FontWeight.w600,
                                ),
                                const Spacer(),
                              ],
                            )
                          ],
                        ),
                      ),
                      Obx(() => AppBgView(
                            width: 55.w,
                            height: 24.w,
                            radius: 15.w,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color:
                                        controller.comics.value.isLike == false
                                            ? Colors.transparent
                                            : COLOR.color_cea3ff),
                                borderRadius: BorderRadius.circular(20.w),
                                gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors:
                                        controller.comics.value.isLike == false
                                            ? [
                                                COLOR.color_9E1Db8,
                                                const Color(0xff5d245c)
                                              ]
                                            : [
                                                Colors.transparent,
                                                Colors.transparent
                                              ])),
                            text: controller.comics.value.isLike == false
                                ? "收藏"
                                : "已收藏",
                            textColor: controller.comics.value.isLike == false
                                ? COLOR.white
                                : COLOR.color_cea3ff,
                            textSize: 12.sp,
                            onTap: () {
                              controller.likeOrCancel(
                                  controller.comics.value.isLike ?? false);
                            },
                          )),
                    ],
                  ))),
        ],
      ),
    );
  }

  _buildTagListView() {
    return Obx(() => controller.comics.value.tagList != null &&
            controller.comics.value.tagList!.isNotEmpty
        ? Row(
            spacing: 20.w,
            children: controller.comics.value.tagList!
                .map((e) => Container(
                    width: 85.w,
                    height: 23.w,
                    decoration: BoxDecoration(
                        border: Border.all(color: COLOR.color_cea3ff),
                        borderRadius: BorderRadius.circular(12.w)),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 12.w,
                          height: 12.w,
                          decoration: BoxDecoration(
                              color: COLOR.color_cea3ff,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(6.w),
                                  topRight: Radius.circular(6.w),
                                  bottomLeft: Radius.circular(6.w),
                                  bottomRight: Radius.circular(2.w))),
                          alignment: Alignment.center,
                          child: TextView(
                            text: "#",
                            color: Colors.black87,
                            fontSize: 9.w,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        5.horizontalSpace,
                        TextView(
                          text: e.title ?? "",
                          color: COLOR.color_cea3ff,
                          textAlign: TextAlign.start,
                          fontSize: 12.w,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    )))
                .toList(),
          ).marginHorizontal(15.w)
        : const SizedBox.shrink());
  }

  Widget _buildInfoView() {
    return Obx(() => TextView(
          text: controller.comics.value.info ?? "",
          fontSize: 13.w,
          color: COLOR.white,
          textAlign: TextAlign.start,
        ).marginHorizontal(15.w));
  }

  ///目录
  _buildCatalogView() {
    return SizedBox(
      height: 110.w,
      child: Obx(() => controller.chapters.isNotEmpty
          ? ListView.separated(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              separatorBuilder: (context, index) => 10.horizontalSpace,
              itemCount: controller.chapters.length,
              itemBuilder: (context, index) {
                final item = controller.chapters[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ImageView(
                      src: item.coverImg ?? "",
                      width: 136.w,
                      height: 76.w,
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    5.verticalSpace,
                    SizedBox(
                      width: 136.w,
                      child: TextView(
                        text: item.chapterTitle ?? "",
                        fontSize: 12.w,
                        color: COLOR.white,
                        textAlign: TextAlign.start,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ).onOpaqueTap(() {
                  controller.showComicsContent(controller.chapters[index]);
                });
              },
            ).marginHorizontal(15.w)
          : const SizedBox.shrink()),
    );
  }

  ///推荐
  _buildRecommendView() {
    return Obx(() => controller.recommends.isNotEmpty
        ? GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 3.w),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 5.w,
              childAspectRatio: 0.63,
            ),
            itemCount: controller.recommends.length,
            itemBuilder: (context, index) => ComicsCell(
              comics: controller.recommends[index],
              isPrevent: false,
            ),
          )
        : const NoData());
  }

  _buildCatalogChapterView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        TextView(
          text: controller.comics.value.isEnd == true ? "完结" : "连载中",
          fontSize: 12.w,
          color: COLOR.color_999999,
        ),
        // 添加竖线分隔符
        Container(
          margin: EdgeInsets.symmetric(horizontal: 10.w),
          width: 1.w,
          height: 12.w,
          color: COLOR.color_999999,
        ),
        TextView(
          text: "本季共${controller.comics.value.chapterNewNum}个内容",
          fontSize: 12.w,
          color: COLOR.color_999999,
        ),
        // 添加竖线分隔符
        Container(
          margin: EdgeInsets.symmetric(horizontal: 10.w),
          width: 1.w,
          height: 12.w,
          color: COLOR.color_999999,
        ),
        TextView(
            text: "${controller.comics.value.chapterNewNum}篇正文",
            fontSize: 12.w,
            color: COLOR.color_999999),
        const Spacer(),
      ],
    );
  }
}
