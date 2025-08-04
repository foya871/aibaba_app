import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/comment_box/comment_box.dart';
import 'package:aibaba_app/components/comment_box/comment_models.dart';
import 'package:aibaba_app/components/image_upload/image_comm.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'novel_comments_page_controller.dart';

class NovelCommentsPage extends GetView<NovelCommentsPageController> {
  const NovelCommentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
        title: const Text("评论"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: _buildBodyView(),
    );
  }

  Widget _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: <Widget>[
              CommentBox.pagedSliver(
                controller: controller.commentController,
                config: const CommentConfig(),
                callbacks: CommentBoxCallbacks(
                  onCommentTap: () {
                    controller.selectedComment.value = null;
                    controller.topComment = null;
                  },
                  onReplyTap: (topComment, comment) {
                    controller.selectedComment.value = comment;
                    controller.topComment = topComment;
                  },
                  onLoadPage: (page) async {
                    await controller.commentController.loadComments(page);
                  },
                  loadReplies: (commentId) async {
                    await controller.commentController.loadReplies(commentId);
                  },
                ),
              ),
            ],
          ).marginOnly(left: 10.w, right: 10.w),
        ),
        _buildBottom(),
      ],
    );
  }

  _buildBottom() {
    return ValueListenableBuilder(
      valueListenable: controller.showComm,
      builder: (context, value, child) {
        return Container(
          padding: EdgeInsets.all(10.w),
          color: COLOR.color_2D2D2D,
          child: Row(
            children: <Widget>[
              Visibility(
                visible: !value,
                maintainState: true,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 315.w,
                      height: 35.w,
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.only(left: 5.w, right: 10.w),
                      decoration: BoxDecoration(
                        color: COLOR.white_10,
                        borderRadius: BorderRadius.circular(18.w),
                      ),
                      child: Row(
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            child: ImageComm(
                                limit: 1,
                                success: (v) {
                                  if (v.isNotEmpty) {
                                    controller.image.value = v[0];
                                    controller.focusNode.requestFocus();
                                  }
                                }),
                          ),
                          ValueListenableBuilder(
                            valueListenable: controller.defaultText,
                            builder: (context, value, child) {
                              return Text(
                                controller.defaultText.value,
                                style: TextStyle(
                                  color: COLOR.color_8e8e93,
                                  fontSize: 13.w,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ).onOpaqueTap(() {
                      controller.focusNode.requestFocus();
                    }),
                    Obx(() {
                      return Column(
                        children: <Widget>[
                          Image.asset(
                            controller.community.value.isLike == true
                                ? AppImagePath.community_praise
                                : AppImagePath.community_praise_no,
                            width: 16.w,
                            height: 16.w,
                          ),
                          Text(
                            Utils.numFmtCh(
                                controller.community.value.fakeLikes ?? 0),
                            style: TextStyle(
                              color: COLOR.color_8e8e93,
                              fontSize: 13.w,
                            ),
                          ),
                        ],
                      ).marginOnly(left: 15.w).onOpaqueTap(() {
                        controller.communityPraise(
                            controller.community.value.dynamicId ?? 0,
                            controller.community.value.isLike ?? false);
                      });
                    }),
                  ],
                ),
              ),
              Visibility(
                visible: value,
                maintainState: true,
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 315.w,
                      height: 100.w,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        color: COLOR.white_10,
                        borderRadius: BorderRadius.circular(15.w),
                      ),
                      child: Row(
                        children: <Widget>[
                          Stack(
                            children: <Widget>[
                              Container(
                                width: 280.w,
                                height: 100.w,
                                clipBehavior: Clip.hardEdge,
                                decoration: const BoxDecoration(
                                    color: COLOR.transparent),
                                child: ValueListenableBuilder(
                                  valueListenable: controller.defaultText,
                                  builder: (context, value, child) {
                                    return TextField(
                                      focusNode: controller.focusNode,
                                      maxLines: 5,
                                      style: TextStyle(
                                        color: COLOR.white,
                                        fontSize: 13.w,
                                      ),
                                      controller: controller.commTextController,
                                      onSubmitted: (value) {
                                        controller.handleComment();
                                      },
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.all(10.w),
                                        hintText: value,
                                        hintStyle: TextStyle(
                                          color: COLOR.color_8e8e93,
                                          fontSize: 13.w,
                                        ),
                                        enabledBorder:
                                            const UnderlineInputBorder(
                                          borderSide: BorderSide(
                                              color:
                                                  Color.fromRGBO(0, 0, 0, 0)),
                                        ),
                                        focusedBorder:
                                            const UnderlineInputBorder(
                                          borderSide: BorderSide(
                                              color:
                                                  Color.fromRGBO(0, 0, 0, 0)),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Obx(() {
                                return controller.image.value.isNotEmpty
                                    ? Positioned(
                                        left: 10.w,
                                        bottom: 10.w,
                                        child: Stack(
                                          children: <Widget>[
                                            ImageView(
                                              src: controller.image.value,
                                              width: 50.w,
                                              height: 50.w,
                                              borderRadius:
                                                  BorderRadius.circular(5.w),
                                            ),
                                            Positioned(
                                              top: 2.w,
                                              right: 2.w,
                                              child: Image.asset(
                                                AppImagePath
                                                    .community_add_delete,
                                                width: 13.w,
                                                height: 13.w,
                                              ).onOpaqueTap(() {
                                                controller.image.value = '';
                                              }),
                                            ),
                                          ],
                                        ),
                                      )
                                    : const SizedBox.shrink();
                              }),
                            ],
                          ),
                          Image.asset(
                            AppImagePath.community_comment_send,
                            width: 16.w,
                            height: 16.w,
                          ).onOpaqueTap(() {
                            controller.handleComment();
                          }),
                        ],
                      ),
                    ),
                    Obx(() {
                      return Column(
                        children: <Widget>[
                          Image.asset(
                            controller.community.value.isLike == true
                                ? AppImagePath.community_praise
                                : AppImagePath.community_praise_no,
                            width: 16.w,
                            height: 16.w,
                          ),
                          Text(
                            Utils.numFmtCh(
                                controller.community.value.fakeLikes ?? 0),
                            style: TextStyle(
                              color: COLOR.color_8e8e93,
                              fontSize: 13.w,
                            ),
                          ),
                        ],
                      ).marginOnly(left: 15.w).onOpaqueTap(() {
                        controller.communityPraise(
                            controller.community.value.dynamicId ?? 0,
                            controller.community.value.isLike ?? false);
                      });
                    }),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class CommentReply {
  final String username;
  final String content;
  final int replyCount;

  CommentReply({
    required this.username,
    required this.content,
    this.replyCount = 0,
  });
}
