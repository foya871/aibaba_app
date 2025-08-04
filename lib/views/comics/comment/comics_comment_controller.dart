import 'package:aibaba_app/components/comment_box/base_comment_controller.dart';
import 'package:aibaba_app/components/comment_box/comment_adapter.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/comment/comment_dynamic_model.dart';
import 'package:aibaba_app/model/comment/comment_send_model.dart';

class ComicCommentController extends BaseCommentController<CommentSendModel> {
  ComicCommentController({required int fictionId, super.pageSize = 20})
      : super(targetId: fictionId);

  @override
  Future<void> loadComments(int page) async {
    List<CommentDynamicModel>? result = await Api.fetchComicCommentList(
      dynamicId: targetId,
      parentId: 0,
      page: page,
      pageSize: pageSize,
    );

    if (result == null || result.isEmpty) {
      if (page == 1) {
        initComments([]);
      } else {
        appendPage([], null);
      }
      return;
    }

    final comments = CommentAdapter.instance.fromCommunityComments(result);

    if (page == 1) {
      initComments(comments);
    } else {
      appendPage(comments, page + 1);
    }
  }

  @override
  Future<void> loadReplies(int commentId) async {
    List<CommentDynamicModel>? result = await Api.fetchComicCommentList(
      dynamicId: targetId,
      parentId: commentId,
      page: 100,
      pageSize: pageSize,
    );

    final comments =
        CommentAdapter.instance.fromCommunityComments(result ?? []);

    refreshReplies(commentId, comments);
  }

  @override
  Future<bool> sendComment({
    required CommentSendModel comment,
  }) async {
    final result = await Api.saveCommicComment(model: comment);

    if (result == null) {
      return false;
    }

    final newComment = CommentAdapter.instance.fromCommunityComment(result);

    /// 单条二级评论没有返回topId， 无法直接插入单条二级评论, 修改parentId为topId
    newComment.parentId = comment.topId ?? 0;
    addCommentToUI(newComment);
    return true;
  }
}
