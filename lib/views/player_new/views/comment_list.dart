/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 19:50:08
 * @LastEditTime: 2025-06-27 18:57:35
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/player/views/comment_list.dart
 */

import 'package:aibaba_app/components/bottom_input_box.dart';
import 'package:aibaba_app/components/comment_box/comment_box.dart';
import 'package:aibaba_app/components/comment_box/comment_models.dart';
import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/model/comment/comment_send_model.dart';
import 'package:aibaba_app/views/player/controllers/video_comment_controller.dart';
import 'package:aibaba_app/views/player_new/controllers/video_play_new_controller.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import '../../../http/api/api.dart';
import '../../../model/comment/comment_model.dart';
import '../../../services/user_service.dart';

class PlayCommentList extends StatefulWidget {
  final int? videoId;
  final VideoPlayNewController vc;
  const PlayCommentList({
    super.key,
    this.videoId,
    required this.vc,
  });

  @override
  PlayerCommentsState createState() => PlayerCommentsState();
}

class PlayerCommentsState extends SafeState<PlayCommentList> {
  ValueNotifier<String> defaultText = ValueNotifier('请输入…');
  final refreshController = EasyRefreshController();
  CommentDisplayData? selectedItem;
  CommentDisplayData? topModel;
  final textController = TextEditingController();
  final focusNode = FocusNode();
  var _selectedImage = '';
  void _updateUI() => setState(() {});
  bool get _hasImg => _selectedImage.isNotEmpty;
  late final int _videoId;
  late final VideoCommentController controller;

  @override
  void initState() {
    super.initState();
    _videoId = widget.videoId ?? 0;
    controller = VideoCommentController(targetId: _videoId);
  }

  void resetUI() {
    selectedItem = null;
    topModel = null;
    defaultText.value = '请输入…';
    textController.text = '';
    _selectedImage = "";
    focusNode.unfocus();
    _updateUI();
  }

  likeCommentAction(CommentModel m) async {
    //长短视频
    final r = await Api.likeVideoComment(
        toLike: !m.isLike.value, commentId: m.commentId);
    if (r) {
      m.isLike.value = !m.isLike.value;
      if (m.isLike.value) {
        m.fakeLikes = m.fakeLikes + 1;
      } else {
        m.fakeLikes = m.fakeLikes - 1;
      }
      if (mounted) {
        setState(() {});
      }
    }
  }

  @override
  void dispose() {
    textController.dispose();
    focusNode.dispose();
    refreshController.dispose();
    super.dispose();
  }

  void _start2Input() {
    focusNode.requestFocus();
    if (selectedItem != null) {
      defaultText.value = "回复 ${selectedItem?.nickname ?? ''}";
    } else {
      defaultText.value = "请输入...";
    }
    _updateUI();
  }

  Future<bool> apiAddComment() async {
    final txt = textController.text;
    if (txt.isEmpty && !_hasImg) {
      showToast('评论内容与图片不能为空');
      return false;
    }
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await controller.sendComment(
            comment: CommentSendModel(
              videoId: _videoId,
              content: txt,
              img: _selectedImage.isEmpty ? null : _selectedImage,
              topId: topModel?.commentId,
              parentId: selectedItem?.commentId,
            ),
          );
        });
    if (result) {
      final isVIP = Get.find<UserService>().isVIP;
      final successTxt = isVIP ? '评论成功！' : '评论成功,请等待审核!';
      showToast(successTxt);
    }
    resetUI();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: EasyRefresh(
              onRefresh: () => controller.pagingController.refresh(),
              controller: refreshController,
              child: CustomScrollView(
                slivers: [
                  CommentBox.pagedSliver(
                    controller: controller,
                    config: const CommentConfig(),
                    callbacks: CommentBoxCallbacks(
                      onCommentTap: () {
                        selectedItem = null;
                        topModel = null;
                        _start2Input();
                      },
                      onReplyTap: (topComment, comment) {
                        selectedItem = comment;
                        topModel = topComment;
                        _start2Input();
                      },
                      loadReplies: (commentId) async {
                        await controller.loadReplies(commentId);
                      },
                      onLoadPage: (page) async {
                        await controller.loadComments(page);
                      },
                    ),
                  )
                ],
              ).paddingHorizontal(14.w),
            ),
          ),
          Obx(() {
            return BottomInputBox(
              hintText: defaultText.value,
              isShowLike: true,
              isLike: widget.vc.video.value.like ?? false,
              fakeLikes: widget.vc.video.value.fakeLikes ?? 0,
              onLike: (isLike) {
                widget.vc.toggleLike();
              },
              onSend: (text, image) async {
                return await apiAddComment();
              },
            );
          })
        ],
      ).onOpaqueTap(() => FocusManager.instance.primaryFocus?.unfocus()),
    );
  }
}
