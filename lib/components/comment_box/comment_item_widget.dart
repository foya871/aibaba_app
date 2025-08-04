import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'comment_models.dart';

/// 评论项组件
class CommentItemWidget extends StatelessWidget {
  /// 评论数据
  final CommentDisplayData comment;

  /// 评论配置
  final CommentConfig config;

  /// 回调集合 - 专门的评论项回调
  final CommentItemCallbacks callbacks;

  /// 该评论的回复列表（由外部传入）
  final List<CommentDisplayData> replies;

  /// 该评论的回复是否展开（由外部传入）
  final bool isReplyExpanded;

  /// 是否展开全部回复（用于区分显示少量回复还是全部回复）
  final bool isAllRepliesExpanded;

  const CommentItemWidget({
    super.key,
    required this.comment,
    required this.config,
    required this.callbacks,
    this.replies = const [],
    this.isReplyExpanded = false,
    this.isAllRepliesExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 主评论内容
          _buildMainComment().onOpaqueTap(() {
            callbacks.onCommentTap?.call();
          }),

          // 回复列表
          if (comment.replyCount > 0) _buildReplySection(),
        ],
      ),
    );
  }

  Widget _buildMainComment() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ImageView(
              src: comment.avatar,
              width: 36.w,
              height: 36.w,
              borderRadius: BorderRadius.circular(36.w / 2),
            ),
            8.horizontalSpace,
            TextView(
              text: comment.nickname,
              fontSize: 12.w,
              color: COLOR.white,
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            4.verticalSpaceFromWidth,
            if (comment.img != null && comment.img!.isNotEmpty)
              ImageView(
                src: comment.img ?? '',
                width: 150.w,
                height: 85.w,
                borderRadius: BorderRadius.circular(5.w),
              ).onOpaqueTap(() {
                var pictures = <String>[];
                pictures.add(comment.img ?? '');
                Get.toImageViewer(pictures);
              }),
            if (comment.img != null && comment.img!.isNotEmpty)
              5.verticalSpaceFromWidth,
            Text(
              comment.content,
              style: TextStyle(
                color: COLOR.white_60,
                fontSize: 12.w,
              ),
            ),
            8.verticalSpaceFromWidth,
            Row(
              children: [
                // 回复按钮
                _buildReplyButton(),

                9.horizontalSpace,
                // 时间
                Text(
                  Utils.dateAgo(comment.time),
                  style: TextStyle(
                    color: COLOR.white_60,
                    fontSize: 12.w,
                  ),
                ),
              ],
            ),
          ],
        ).paddingLeft(44.w),
      ],
    );
  }

  /// 构建回复按钮
  Widget _buildReplyButton() {
    return Container(
      height: 26.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(26.w / 2),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Center(
        child: Row(
          children: [
            Text(
              comment.replyCount == 0 ? '回复' : '${comment.replyCount}回复',
              style: TextStyle(
                color: COLOR.white_60,
                fontSize: 12.w,
              ),
            ),
            4.horizontalSpace,
            ImageView(
              src: AppImagePath.community_arrow,
              width: 12.w,
              height: 12.w,
            ),
          ],
        ),
      ).onOpaqueTap(() {
        if (isReplyExpanded || comment.replyCount == 0) {
          callbacks.onReplyTap?.call(comment, comment);
        } else {
          callbacks.onOpenReplyExpansion?.call(comment.commentId);
        }
      }),
    );
  }

  /// 构建回复区域
  Widget _buildReplySection() {
    // 只有在展开且有回复数据时才显示
    if (!isReplyExpanded || replies.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildReplyList(replies);
  }

  /// 构建回复列表
  Widget _buildReplyList(List<CommentDisplayData> replies) {
    // 判断是否有更多回复需要展开/收起
    final totalCount = replies.length;
    final defaultCount = config.defaultReplyCount;
    final hasMoreThanDefault = totalCount > defaultCount;

    // 根据展开状态决定显示的回复数量
    final displayReplies =
        isAllRepliesExpanded ? replies : replies.take(defaultCount).toList();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.color_2D2D2D,
        borderRadius: BorderRadius.circular(6.w),
      ),
      padding: EdgeInsets.all(11.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 回复列表
          _buildReplyListView(displayReplies),

          10.verticalSpaceFromWidth,
          // 展开/收起按钮（仅在有更多回复时显示）
          if (hasMoreThanDefault) _buildToggleRepliesButton(totalCount),
        ],
      ),
    ).paddingOnly(left: 44.w, top: 10.w);
  }

  /// 构建回复ListView
  Widget _buildReplyListView(List<CommentDisplayData> displayReplies) {
    if (displayReplies.isEmpty) {
      return const SizedBox.shrink();
    }

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: displayReplies.length,
      padding: EdgeInsets.zero,
      separatorBuilder: (context, index) => SizedBox(height: 12.w),
      itemBuilder: (context, index) {
        return _buildReplyItem(displayReplies[index]);
      },
    );
  }

  /// 构建单个回复项
  Widget _buildReplyItem(CommentDisplayData reply) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 回复用户信息
          Row(
            children: [
              ImageView(
                src: reply.avatar,
                width: 24.w,
                height: 24.w,
                borderRadius: BorderRadius.circular(24.w / 2),
              ),
              8.horizontalSpace,
              Expanded(
                child: Text(
                  reply.nickname,
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 12.w,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          SizedBox(height: 6.w),
          if (reply.img != null && reply.img!.isNotEmpty)
            ImageView(
              src: reply.img ?? '',
              width: 150.w,
              height: 85.w,
              borderRadius: BorderRadius.circular(5.w),
            ).marginOnly(left: 24.w, top: 5.w).onOpaqueTap(() {
              var pictures = <String>[];
              pictures.add(reply.img ?? '');
              Get.toImageViewer(pictures);
            }),
          5.verticalSpaceFromWidth,
          // 回复内容
          Text(
            reply.content,
            style: TextStyle(
              color: COLOR.white_60,
              fontSize: 12.w,
              height: 1.4,
            ),
            overflow: TextOverflow.ellipsis,
          ).paddingOnly(left: 32.w).onOpaqueTap(() {
            callbacks.onReplyTap?.call(comment, reply);
          }),
        ],
      ),
    );
  }

  /// 构建展开/收起回复按钮
  Widget _buildToggleRepliesButton(int totalCount) {
    return Row(
      children: [
        Text(
          isAllRepliesExpanded ? '收起回复' : '展开全部$totalCount条回复',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 13.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        Icon(
          isAllRepliesExpanded
              ? Icons.keyboard_arrow_up
              : Icons.keyboard_arrow_down,
          color: COLOR.white,
          size: 16.w,
        ),
      ],
    ).onOpaqueTap(() {
      callbacks.onToggleAllReplyExpansion?.call(comment.commentId);
    });
  }
}
