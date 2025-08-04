import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/novel/novel_chapter.dart';
import 'package:aibaba_app/model/novel/novel_details_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';

class NovelCatalogDialogView extends StatelessWidget {
  final List<Chapters> chapters;
  final int currentChapterIndex;

  final double? height;
  final Function(int)? onTapItem;

  NovelCatalogDialogView({
    super.key,
    required this.chapters,
    required this.currentChapterIndex,
    this.height,
    this.onTapItem,
  });

  var catalogTypeIsList = true.obs;
  var _isAscending = true.obs;

  @override
  Widget build(BuildContext context) {
    final double _height = MediaQuery.of(context).size.height * 3 / 5;
    return Container(
      width: double.infinity,
      height: height ?? _height,
      color: COLOR.transparent,
      child: Scaffold(
        backgroundColor: COLOR.transparent,
        appBar: CommonAppbar(
          automaticallyImplyLeading: false,
          backgroundColor: COLOR.transparent,
          shadowColor: COLOR.transparent,
          actions: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: ImageView(
                src: AppImagePath.app_default_home_wish_dialog_close,
                width: 25.w,
                height: 25.w,
              ),
            ),
          ],
        ),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
          decoration: BoxDecoration(
            color: COLOR.color_2D2D2D,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.w),
              topRight: Radius.circular(15.w),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  TextView(
                    text: "连载中",
                    color: COLOR.white,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(width: 5.w),
                  Expanded(
                    child: TextView(
                      text: "更新到${chapters.length}话",
                      color: COLOR.color_cea3ff,
                      fontSize: 15.w,
                      textAlign: TextAlign.left,
                    ),
                  ),
                  Obx(
                    () => Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        TextView(
                          text: _isAscending.value ? "正序" : "逆序",
                          color: COLOR.color_999999,
                          fontSize: 12.w,
                        ),
                        IconButton(
                          icon: Icon(Icons.swap_vert),
                          onPressed: () {},
                        ),
                      ],
                    ).onTap(() {
                      _isAscending.value = !_isAscending.value;
                    }),
                  ),
                ],
              ),
              Expanded(
                child: Obx(
                  () => catalogTypeIsList.value
                      ? ListView.builder(
                          itemCount: chapters.length,
                          padding: EdgeInsets.symmetric(vertical: 15.w),
                          itemBuilder: (BuildContext context, int index) {
                            var curIndex = index;
                            if (!_isAscending.value) {
                              curIndex = chapters.length - 1 - index;
                            }
                            return InkWell(
                              onTap: () => onTapItem?.call(curIndex),
                              child: _buildItemCatalogListView(
                                  chapters[curIndex], curIndex),
                            );
                          },
                        )
                      : GridView.builder(
                          itemCount: chapters.length,
                          padding: EdgeInsets.symmetric(vertical: 15.w),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 8,
                            mainAxisSpacing: 10.w,
                            crossAxisSpacing: 15.w,
                          ),
                          itemBuilder: (BuildContext context, int index) {
                            return GestureDetector(
                              onTap: () => onTapItem?.call(index),
                              child: Container(),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildItemCatalogListView(Chapters chapter, int index) {
    return SizedBox(
      width: double.infinity,
      height: 40.w,
      child: Row(
        children: [
          currentChapterIndex == index
              ? ImageView(
                  src: AppImagePath.novel_current_chapter,
                  width: 15.w,
                  height: 15.w,
                ).marginOnly(right: 5.w)
              : const SizedBox.shrink(),

          TextView(
            text: "$index-${chapter.chapterTitle ?? ""}",
            color: COLOR.white,
            fontSize: 15.w,
          ),

          Expanded(
            child: index == 0
                ? SizedBox.shrink()
                : Align(
                    alignment: Alignment.centerRight,
                    child: ImageView(
                      src: AppImagePath.novel_vip,
                      width: 15.w,
                      height: 15.w,
                    ).marginOnly(right: 5.w),
                  ),
          ),

          SizedBox(width: 5.w),
          // ImageView(
          //   AppImagePath.chapter_new,
          //   height: 12.w,
          // ).marginOnly(right: 5.w),
        ],
      ),
    );
  }
}
