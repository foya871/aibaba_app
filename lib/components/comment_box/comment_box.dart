import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import 'package:aibaba_app/components/ad/ad_info_model.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/components/no_more/no_more.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/utils/ad_jump.dart';

import 'base_comment_controller.dart';
import 'comment_item_widget.dart';
import 'comment_models.dart';

class CommentBox extends StatelessWidget {
  final BaseCommentController controller;

  final CommentConfig config;

  /// 回调函数
  final CommentBoxCallbacks callbacks;

  /// 是否使用 Sliver 模式
  /// null: 自动检测
  /// true: 强制使用 PagedSliverList
  /// false: 强制使用 ListView
  final bool? useSliver;

  const CommentBox({
    super.key,
    required this.controller,
    required this.config,
    required this.callbacks,
    this.useSliver,
  });

  /// 便捷构造函数：创建 ListView 模式
  const CommentBox.listView({
    super.key,
    required this.controller,
    required this.config,
    required this.callbacks,
  }) : useSliver = false;

  /// 便捷构造函数：创建 PagedSliverList 模式
  const CommentBox.pagedSliver({
    super.key,
    required this.controller,
    required this.config,
    required this.callbacks,
  }) : useSliver = true;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        // 决定使用哪种模式
        final shouldUseSliver = _shouldUseSliver(context);

        // 根据模式设置控制器
        if (shouldUseSliver) {
          if (!controller.isPagingMode) {
            // 切换到分页模式
            controller.enablePagingMode(
              onLoadPage: callbacks.onLoadPage ?? _defaultLoadPage,
            );
          }
          return _buildPagedSliverList();
        } else {
          if (controller.isPagingMode) {
            // 切换到列表模式
            controller.enableListMode();
          }
          return _buildListView();
        }
      },
    );
  }

  /// 判断是否应该使用 Sliver 模式
  bool _shouldUseSliver(BuildContext context) {
    // 如果明确指定了 useSliver，则使用指定值
    if (useSliver != null) {
      return useSliver!;
    }

    // 自动检测：检查是否在 CustomScrollView 中
    return _isInCustomScrollView(context);
  }

  /// 检测是否在 CustomScrollView 中
  bool _isInCustomScrollView(BuildContext context) {
    bool isInCustomScrollView = false;
    context.visitAncestorElements((element) {
      if (element.widget is CustomScrollView) {
        isInCustomScrollView = true;
        return false;
      }
      return true;
    });
    return isInCustomScrollView;
  }

  /// 构建 PagedSliverList
  Widget _buildPagedSliverList() {
    return PagedSliverList<int, CommentDisplayData>(
      pagingController: controller.pagingController,
      builderDelegate: PagedChildBuilderDelegate<CommentDisplayData>(
        itemBuilder: (context, comment, index) {
          if (comment.isAd) {
            return _buildAD(comment.adInfo!);
          }
          return _buildCommentItem(comment);
        },
        firstPageProgressIndicatorBuilder: (context) =>
            _buildLoadingIndicator(),
        newPageProgressIndicatorBuilder: (context) => const NoMore(),
        firstPageErrorIndicatorBuilder: (context) => const NoData(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
      ),
    );
  }

  /// 构建 ListView
  Widget _buildListView() {
    final commentsWithAd = controller.commentsWithAd;

    return ListView.builder(
      itemCount: commentsWithAd.length,
      itemBuilder: (context, index) {
        final comment = commentsWithAd[index];
        if (comment.isAd) {
          return _buildAD(comment.adInfo!);
        }
        return _buildCommentItem(comment);
      },
    );
  }

  // 广告
  Widget _buildAD(AdInfoModel adInfo) {
    return Row(
      children: [
        ImageView(
          src: adInfo.adImage,
          width: 36.w,
          height: 36.w,
          borderRadius: BorderRadius.circular(36.w / 2),
        ),
        8.horizontalSpace,
        TextView(
          text: adInfo.adName,
          fontSize: 12.w,
          color: Colors.blue,
        ),
      ],
    ).onOpaqueTap(() {
      kAdjump(adInfo);
    });
  }

  /// 构建单个评论项
  Widget _buildCommentItem(CommentDisplayData comment) {
    final replies = controller.getReplies(comment.commentId);
    final isReplyExpanded = controller.isReplyExpanded(comment.commentId);
    final isAllRepliesExpanded =
        controller.isAllRepliesExpanded(comment.commentId);

    return CommentItemWidget(
      comment: comment,
      config: config,
      callbacks: CommentItemCallbacks(
        onCommentTap: callbacks.onCommentTap,
        onReplyTap: callbacks.onReplyTap,
        onToggleAllReplyExpansion: (commentId) {
          controller.toggleAllReplyExpansion(commentId);
        },
        onOpenReplyExpansion: (commentId) async {
          await callbacks.loadReplies?.call(commentId);
          controller.openReplyExpansion(commentId);
        },
      ),
      replies: replies,
      isReplyExpanded: isReplyExpanded,
      isAllRepliesExpanded: isAllRepliesExpanded,
    ).padding(config.padding);
  }

  /// 默认加载页面方法（如果没有提供）
  Future<void> _defaultLoadPage(int page) async {
    // 空实现，需要外部提供
    debugPrint('Warning: No onLoadPage callback provided');
  }

  /// 构建加载指示器
  Widget _buildLoadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
