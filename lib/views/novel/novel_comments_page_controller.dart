import 'package:aibaba_app/components/comment_box/comment_models.dart';
import 'package:aibaba_app/model/comment/comment_dynamic_model.dart';
import 'package:aibaba_app/views/novel/comment/novel_comment_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:aibaba_app/components/easy_toast.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/community/community_model.dart';
import 'package:aibaba_app/views/community/widget/debounce_click.dart';

import '../../model/comment/comment_send_model.dart';
import '../../services/user_service.dart';

class NovelCommentsPageController extends GetxController {
  var dynamicId = 0.obs;
  ValueNotifier<bool> showComm = ValueNotifier(false);
  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<String> defaultText = ValueNotifier('请输入…');
  var community = CommunityModel.fromJson({}).obs;
  var params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;
  var image = ''.obs;
  final debounceClick = DebounceClick(milliseconds: 1000);

  late NovelCommentController commentController;
  CommentDisplayData? topComment;
  Rx<CommentDisplayData?> selectedComment = Rx<CommentDisplayData?>(null);

  @override
  void onClose() {
    commTextController.dispose();
    focusNode.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    dynamicId.value = int.tryParse(Get.parameters['dynamicId'] ?? '') ?? 0;
    commentController = NovelCommentController(fictionId: dynamicId.value);
    selectedComment.listen((value) {
      if (value != null) {
        defaultText.value = '回复@${value.nickname}';
      } else {
        defaultText.value = '请输入…';
      }
    });
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
  }

  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );

    if (result) {
      int fakeLikes = community.value.fakeLikes ?? 0;
      if (isLike) {
        fakeLikes = fakeLikes - 1;
      } else {
        fakeLikes = fakeLikes + 1;
      }
      bool like = community.value.isLike ?? false;
      community.update((data) {
        data?.isLike = !like;
        data?.fakeLikes = fakeLikes;
      });
      community.refresh();
    }
  }

  Future handleComment() async {
    params.value.parentId = topComment?.commentId ?? 0;
    params.value.topId = topComment?.commentId ?? 0;
    params.value.fictionId = dynamicId.value;
    params.value.content = commTextController.text;
    params.value.img = image.value;
    if (params.value.content!.isEmpty && params.value.img!.isEmpty) {
      EasyToast.show('评论内容与图片不能为空');
      return;
    }

    debounceClick.run(() async {
      final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await commentController.sendComment(comment: params.value);
        },
      );

      if (result) {
        params.value = CommentSendModel.fromJson({
          'parentId': 0,
          'topId': 0,
        });
        EasyToast.show(
            !Get.find<UserService>().isVIP ? "评论成功！" : '评论成功,请等待审核!');
        if (Get.find<UserService>().isVIP) update();
      }
      params.value.content = '';
      params.value.img = '';
      commTextController.text = '';
      image.value = '';
      defaultText.value = '请输入…';
      focusNode.unfocus();
    });
  }
}
