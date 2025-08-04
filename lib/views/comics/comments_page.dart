import 'package:aibaba_app/components/bottom_input_box.dart';
import 'package:aibaba_app/components/comment_box/comment_box.dart';
import 'package:aibaba_app/components/comment_box/comment_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../components/app_bar/common_appbar.dart';
import 'comments_page_controller.dart';

class CommentsPage extends GetView<CommentsPageController> {
  const CommentsPage({super.key});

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
    return SafeArea(
      child: Column(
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
                    loadReplies: (commentId) async {
                      await controller.commentController.loadReplies(commentId);
                    },
                    onLoadPage: (page) async {
                      await controller.commentController.loadComments(page);
                    },
                  ),
                ),
              ],
            ).marginOnly(left: 10.w, right: 10.w),
          ),
          Obx(() {
            return BottomInputBox(
              hintText: controller.defaultText.value,
              isLike: controller.isLike.value,
              fakeLikes: controller.likeNum.value,
              onLike: (isLike) {
                controller.communityPraise(controller.dynamicId.value, isLike);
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
