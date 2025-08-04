import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/novel/novel_list.dart';
import 'package:aibaba_app/routes/routes.dart';

import '../model/comics/comics_book.dart';
import '../utils/color.dart';
import '../utils/utils.dart';

class NovelCell extends StatelessWidget {
  final NovelList novel;
  final bool isAudio;
  final VoidCallback? onTap; // 添加自定义点击事件回调

  const NovelCell({
    super.key,
    required this.novel,
    this.isAudio = false,
    this.onTap, // 添加自定义点击事件回调
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap ??
          () {
            // 使用自定义点击事件，如果未提供则使用默认行为
            Get.toNovelReadContent(
              fictionId: novel.fictionId ?? 0,
              chapterIndex: 0,
            );
          },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ImageView(
                src: novel.coverImg ?? "",
                width: 115.w,
                height: 160.w,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.circular(5.w),
              ),
              Positioned(
                top: 0,
                left: 0,
                child: AppBgView(
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                  radius: 5.w,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(5.w),
                      topRight: Radius.circular(5.w),
                      bottomRight: Radius.circular(5.w)),
                  backgroundColor: novel.end == true
                      ? COLOR.color_1B1B1B
                      : COLOR.color_d439fe.withOpacity(0.7),
                  text: novel.end == true
                      ? "共${novel.chapterNewNum}话"
                      : "更新至${novel.chapterNewNum}话",
                  textSize: 12.w,
                  textColor:
                      novel.end == true ? COLOR.white : COLOR.color_111316,
                ),
              ),
              // Positioned(
              //   left: 0,
              //   right: 0,
              //   bottom: 0,
              //   child: AppBgView(
              //     borderRadius: BorderRadius.only(
              //       bottomLeft: Radius.circular(5.w),
              //       bottomRight: Radius.circular(5.w),
              //     ),
              //     padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
              //     backgroundColor: COLOR.color_111316.withValues(alpha: 0.5),
              //     text: "${Utils.numFmt(comics.fakeWatchTimes ?? 0)}观看",
              //     textColor: COLOR.white,
              //     textSize: 12.sp,
              //     alignment: Alignment.centerLeft,
              //   ),
              // ),
            ],
          ),
          3.verticalSpaceFromWidth,
          Align(
            alignment: Alignment.centerLeft,
            child: TextView(
              text: novel.fictionTitle ?? "",
              fontSize: 13.w,
              color: COLOR.white,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }
}
