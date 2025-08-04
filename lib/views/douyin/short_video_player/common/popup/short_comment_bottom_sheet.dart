import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../utils/color.dart';
import 'package:aibaba_app/components/comment_box/comment_box.dart';
import 'package:aibaba_app/components/comment_box/comment_models.dart';
import 'package:aibaba_app/components/bottom_input_box.dart';
import 'package:aibaba_app/model/comment/comment_send_model.dart';
import 'package:aibaba_app/views/player/controllers/video_comment_controller.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:aibaba_app/components/diolog/dialog.dart';

class ShortCommentBottomSheet extends AbstractBottomSheet {
  final int videoId;
  ShortCommentBottomSheet(this.videoId) : super(isScrolledControlled: true);

  // 状态和控制器
  final ValueNotifier<String> defaultText = ValueNotifier('请输入…');
  CommentDisplayData? selectedItem;
  CommentDisplayData? topModel;
  String _selectedImage = '';
  late final VideoCommentController controller =
      VideoCommentController(targetId: videoId);
  late final CommentSendModel sendComment = CommentSendModel(videoId: videoId);

  bool get _hasImg => _selectedImage.isNotEmpty;

  void resetUI() {
    sendComment.content = '';
    sendComment.img = '';
    sendComment.parentId = null;
    sendComment.topId = null;
    selectedItem = null;
    topModel = null;
    defaultText.value = '请输入…';
    _selectedImage = "";
  }

  void _start2Input(BuildContext context) {
    if (selectedItem != null) {
      defaultText.value = "回复 ${selectedItem?.nickname ?? ''}";
    } else {
      defaultText.value = "请输入...";
    }
  }

  Future<bool> apiAddComment(BuildContext context) async {
    sendComment.parentId = selectedItem?.commentId;
    sendComment.topId = topModel?.commentId;

    if (sendComment.content?.isEmpty == true && !_hasImg) {
      showToast('评论内容与图片不能为空');
      return false;
    }
    final result = await LoadingView.singleton.wrap(
        context: context,
        asyncFunction: () async {
          return await controller.sendComment(
            comment: sendComment,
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

  Widget _buildClose() => Image.asset(
        AppImagePath.short_close_white_circle,
        width: 30.w,
        height: 30.w,
      ).onTap(Get.back);

  Widget _buildHeader() => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 18.horizontalSpace,
          Text(
            '评论',
            style: TextStyle(
              fontSize: 18.w,
              fontWeight: FontWeight.w600,
            ),
          ),
          // Image.asset(
          //   AppImagePath.short_close_popup,
          //   width: 18.w,
          //   height: 18.w,
          // ).onOpaqueTap(Get.back)
        ],
      );

  @override
  Widget build() {
    return Builder(builder: (context) {
      return SafeArea(
        bottom: false,
        child: Container(
          // decoration: const BoxDecoration(
          //   color: COLOR.color_13141F,
          // ),
          constraints: BoxConstraints(maxHeight: 0.7.sh),
          padding: EdgeInsets.only(top: 17.w),
          child: Column(
            children: [
              _buildClose().marginOnly(right: 10.w, bottom: 5.w).centerRight,
              Expanded(
                child: Container(
                  color: COLOR.color_2D2D2D,
                  child: Column(
                    children: [
                      _buildHeader().marginVertical(12.w),
                      const DefaultDivider(color: COLOR.color_1F1F1F),
                      20.verticalSpaceFromWidth,
                      // 评论列表
                      Expanded(
                        child: CustomScrollView(
                          slivers: [
                            CommentBox.pagedSliver(
                              controller: controller,
                              config: const CommentConfig(),
                              callbacks: CommentBoxCallbacks(
                                onCommentTap: () {
                                  selectedItem = null;
                                  topModel = null;
                                  _start2Input(context);
                                },
                                onReplyTap: (topComment, comment) {
                                  selectedItem = comment;
                                  topModel = topComment;
                                  _start2Input(context);
                                },
                                loadReplies: (commentId) async {
                                  await controller.loadReplies(commentId);
                                },
                                onLoadPage: (page) async {
                                  await controller.loadComments(page);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      // 底部输入框
                      ValueListenableBuilder<String>(
                        valueListenable: defaultText,
                        builder: (context, value, child) {
                          return BottomInputBox(
                            hintText: value,
                            onSend: (text, image) async {
                              sendComment.content = text;
                              sendComment.img = image;
                              return await apiAddComment(context);
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                color: COLOR.color_2D2D2D,
                height: Get.mediaQuery.padding.bottom,
              )
            ],
          ),
        ).onOpaqueTap(() {
          FocusManager.instance.primaryFocus?.unfocus();
        }),
      );
    });
  }
}
