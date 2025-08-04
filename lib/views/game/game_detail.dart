import 'package:aibaba_app/components/bottom_input_box.dart';
import 'package:aibaba_app/components/comment_box/comment_box.dart';
import 'package:aibaba_app/components/comment_box/comment_models.dart';
import 'package:aibaba_app/components/image_upload/image_comm.dart';
import 'package:aibaba_app/views/community/widget/community_ad.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';

import 'package:short_video_mudle/short_video_mudle.dart';

import '../../components/ad/ad_enum.dart';
import '../../components/app_bar/common_appbar.dart';
import '../../utils/color.dart';
import '../../utils/utils.dart';

import 'game_detail_controller.dart';

class GameDetailPage extends GetView<GameDetailController> {
  const GameDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // extendBodyBehindAppBar: true,
        // appBar: ExtendTransparentAppBar(
        //   backColor: COLOR.white,
        //   iconSize: 16.w,
        // ),
        appBar: CommonAppbar(
          title: const Text("游戏详情"),
          backgroundColor: COLOR.color_090B16,
        ),
        body: SafeArea(
          child: Container(
            color: COLOR.color_090B16,
            child: Column(
              children: [
                Expanded(
                  child: CustomScrollView(
                    // physics: const ClampingScrollPhysics(),
                    slivers: <Widget>[
                      // _buildTop1(),
                      _buildTop(),
                      _buildTitle(),
                      10.verticalSpace.sliver,
                      _buildImageList(),
                      10.verticalSpace.sliver,
                      _buildBuy(),
                      10.verticalSpace.sliver,
                      CommunityAd(address: AdApiType.INSERT_ICON)
                          .sliver,
                      Obx(() {
                        return Text(
                          '全部评论（${controller.detail.value.commentNum ?? 0}）',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 14.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ).marginOnly(bottom: 10.w).sliver;
                      }),
                      CommentBox.pagedSliver(
                        controller: controller.commentController,
                        config: CommentConfig(
                          padding: EdgeInsets.all(10.w),
                        ),
                        callbacks: CommentBoxCallbacks(
                          onCommentTap: () {
                            controller.selectedComment.value = null;
                            controller.topComment = null;
                          },
                          onReplyTap: (topComment, comment) {
                            controller.selectedComment.value = comment;
                            controller.topComment = topComment;
                          },
                          loadReplies: (commentId) async {
                            await controller.commentController
                                .loadReplies(commentId);
                          },
                          onLoadPage: (page) async {
                            await controller.commentController
                                .loadComments(page);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(() {
                  return BottomInputBox(
                    hintText: controller.defaultText.value,
                    isLike: controller.detail.value.isLike ?? false,
                    fakeLikes: controller.detail.value.fakeLikes ?? 0,
                    onLike: (isLike) {
                      controller.communityPraise(controller.gameId, isLike);
                    },
                    onSend: (text, image) async {
                      controller.params.value.content = text;
                      controller.params.value.img = image;
                      return await controller.handleComment();
                    },
                  );
                }),
              ],
            ),
          ).onOpaqueTap(() {
            FocusManager.instance.primaryFocus?.unfocus();
          }),
        ));
  }

/*  */

  _buildTop() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            controller.detail.value.gameName ?? '',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '${Utils.numFmtCh(controller.detail.value.fakeWatchTimes ?? 0)}浏览',
                style: TextStyle(
                  color: COLOR.color_7B808E,
                  fontSize: 12.w,
                ),
              ),
              // Text(
              //   '发布时间：${Utils.dateAgo( '')}',
              //   style: TextStyle(
              //     color: COLOR.color_7B808E,
              //     fontSize: 12.w,
              //   ),
              // ),
            ],
          ).marginOnly(top: 5.w),
        ],
      ).marginOnly(top: 5.w).marginHorizontal(10.w).sliver;
    });
  }

  _buildTitle() {
    return Obx(() => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextView(
              text: '游戏简介',
              fontSize: 16.w,
              color: COLOR.white,
              fontWeight: FontWeight.w500,
            ),
            6.verticalSpace,
            TextView(
              text: controller.detail.value.gameIntroduction ?? "",
              fontSize: 13.w,
              color: COLOR.white,
              fontWeight: FontWeight.w500,
            ),
          ],
        ).marginHorizontal(10.w).sliver);
  }

  _buildImageList() {
    return Obx(() {
      final list = controller.detail.value.publicityList ?? [];
      return Column(
        children: List.generate(list.length, (index) {
          final item = list[index];
          return ImageView(
            src: item,
            height: 195.w,
            width: 1.sw,
          );
        }),
      ).marginHorizontal(10.w).sliver;
    });
  }

  _buildBuy() {
    return Obx(() => controller.detail.value.isNull
        ? Container()
        : Container(
            height: 40.w,
            width: 332.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: COLOR.color_1F7CFF,
              borderRadius: BorderRadius.circular(21.w),
            ),
            child: TextView(
              text: controller.bottomText,
              fontWeight: FontWeight.w500,
              fontSize: 14.w,
              color: COLOR.white,
            ),
          ).marginHorizontal(10.w).onOpaqueTap(controller.unlockGame).sliver);
  }
}
