import 'package:aibaba_app/components/comment_box/comment_models.dart';
import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:aibaba_app/components/easy_toast.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/comment/comment_send_model.dart';
import 'package:aibaba_app/model/community/community_info_model.dart';
import 'package:aibaba_app/model/community/community_model.dart';
import 'package:aibaba_app/model/community/community_video_model.dart';
import 'package:aibaba_app/views/community/detail/community_comment_controller.dart';
import 'package:aibaba_app/views/community/widget/debounce_click.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http_service/http_service.dart';

import '../../../services/user_service.dart';

class CommunityDetailPageController extends GetxController {
  late int dynamicId;
  var community = CommunityModel.fromJson({}).obs;
  var video = CommunityVideoModel.fromJson({}).obs;
  var communityInfoList = <CommunityInfoModel>[].obs;
  var communityInfoList01 = <CommunityInfoModel>[].obs;
  var pictures = <String>[].obs;

  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  final defaultText = '请输入…'.obs;
  final params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;

  final debounceClick = DebounceClick(milliseconds: 1000);

  late CommunityCommentController commentController;
  CommentDisplayData? topComment;
  Rx<CommentDisplayData?> selectedComment = Rx<CommentDisplayData?>(null);

  @override
  void onInit() {
    dynamicId = int.tryParse(Get.parameters['dynamicId'] ?? '') ?? 0;
    params.value.dynamicId = dynamicId;
    getDynamicInfo(dynamicId);

    commentController = CommunityCommentController(dynamicId: dynamicId);

    super.onInit();

    selectedComment.listen((comment) {
      if (comment != null) {
        defaultText.value = '回复@${comment.nickname}';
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

  @override
  void onClose() {
    focusNode.dispose();
    super.onClose();
  }

  Future getDynamicInfo(int dynamicId) async {
    final result = await Api.getDynamicInfo(
      dynamicId: dynamicId,
    );

    if (result != null) {
      community.value = result;

      if (community.value.contentText != null &&
          community.value.contentText!.isNotEmpty) {
        communityInfoList.add(
            CommunityInfoModel.addText(0, community.value.contentText ?? ''));
        communityInfoList01.add(
            CommunityInfoModel.addText(0, community.value.contentText ?? ''));
      }

      if (community.value.images != null) {
        for (int i = 0; i < community.value.images!.length; i++) {
          communityInfoList.add(
              CommunityInfoModel.addImage(1, community.value.images![i], i));
          communityInfoList01.add(
              CommunityInfoModel.addImage(1, community.value.images![i], i));
          pictures.add(community.value.images![i]);
        }
      }

      if (community.value.video != null) {
        communityInfoList
            .add(CommunityInfoModel.addVideo(2, community.value.video!));
        communityInfoList01
            .add(CommunityInfoModel.addVideo(2, community.value.video!));
      }

      if (communityInfoList01.length > 2) {
        communityInfoList01.value = communityInfoList01.sublist(0, 2);
      }
    }
  }

  Future communityAttention(int toUserId, bool isAttention) async {
    final result = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );

    if (result) {
      community.update((data) {
        data?.attention = !isAttention;
      });
      community.refresh();
    }
  }

  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.communityPraise(
          dynamicId: dynamicId,
          isLike: isLike,
        );
      },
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

  Future<int?> buyDynamic() async {
    final result = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.buyCommunity(dynamicId: dynamicId);
      },
    );

    if (result != null && result is BaseRespModel) {
      if (result.code == 200) {
        community.update((data) {
          data?.canWatch = true;
          data?.dynamicMark = 0;
        });
        community.refresh();
      }
      return result.code;
    }
    return null;
  }

  Future<bool> handleComment() async {
    params.value.parentId = selectedComment.value?.commentId ?? 0;
    params.value.topId = topComment?.commentId ?? 0;
    if (params.value.content!.isEmpty && params.value.img!.isEmpty) {
      EasyToast.show('评论内容与图片不能为空');
      return false;
    }

    final result = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await commentController.sendComment(
          comment: params.value,
        );
      },
    );

    if (result) {
      EasyToast.show(!Get.find<UserService>().isVIP ? "评论成功！" : '评论成功,请等待审核!');
      if (Get.find<UserService>().isVIP) update();
    }
    params.value.parentId = 0;
    params.value.topId = 0;
    params.value.content = '';
    params.value.img = '';
    selectedComment.value = null;
    topComment = null;
    focusNode.unfocus();
    return result;
  }
}
