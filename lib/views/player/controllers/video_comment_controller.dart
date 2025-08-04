import 'package:aibaba_app/components/comment_box/base_comment_controller.dart';
import 'package:aibaba_app/components/comment_box/comment_adapter.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/comment/comment_send_model.dart';

class VideoCommentController extends BaseCommentController<CommentSendModel> {
  VideoCommentController({required super.targetId});

  @override
  Future<void> loadComments(int page) async {
    var result = await Api.getVideoComment(
        videoId: targetId, page: page, pageSize: pageSize);

    if (result == null || result.isEmpty) {
      if (page == 1) {
        initComments([]);
      } else {
        appendPage([], null);
      }
      return;
    }

    final comments = CommentAdapter.instance.fromVideoCommentsSafely(result);

    if (page == 1) {
      initComments(comments);
    } else {
      appendPage(comments, page + 1);
    }
  }

  @override
  Future<void> loadReplies(int commentId) async {
    var results = await Api.getVideoComment(
        videoId: targetId, page: 1, pageSize: 100, parentId: commentId);
    final comments = CommentAdapter.instance.fromVideoCommentsSafely(results);
    refreshReplies(commentId, comments);
  }

  @override
  Future<bool> sendComment({
    required CommentSendModel comment,
  }) async {
    comment.videoId = targetId;
    final result = await Api.saveVideoComment2(model: comment);
    if (result == null) {
      return false;
    }

    final newComment = CommentAdapter.instance.fromVideoComment(result);

    /// 单条二级评论没有返回topId， 无法直接插入单条二级评论, 修改parentId为topId
    newComment.parentId = comment.topId ?? 0;
    addCommentToUI(newComment);
    return true;
  }
}
