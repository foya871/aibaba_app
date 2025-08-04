import 'dart:ui';

import 'package:aibaba_app/components/comment_box/comment_models.dart';
import 'package:aibaba_app/views/game/comment/game_comment_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import 'package:aibaba_app/components/easy_toast.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/comment/comment_send_model.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/enum.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/community/widget/debounce_click.dart';

import '../../components/diolog/dialog.dart';
import '../../components/diolog/loading/loading_view.dart';
import '../../model/game/game_detail_model.dart';
import '../../services/user_service.dart';
import '../../utils/color.dart';

class GameDetailController extends GetxController {
  var dynamicId = 0.obs;

  int gameId = 0;
  var detail = GameDetailModel.fromJson({}).obs;

  final userService = Get.find<UserService>();

  ValueNotifier<String> defaultText = ValueNotifier('请输入…');

  var params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;

  final debounceClick = DebounceClick(milliseconds: 1000);

  get bottomText =>
      detail.value.buyGame == true ? "已解锁" : '${detail.value.priceGold}金币解锁游戏';

  String get extractionText => (detail.value.extractionCode ?? "").isEmpty
      ? ""
      : "提取码${detail.value.extractionCode}";

  late GameCommentController commentController;
  Rx<CommentDisplayData?> selectedComment = Rx<CommentDisplayData?>(null);
  CommentDisplayData? topComment;

  @override
  void onInit() {
    super.onInit();
    gameId = int.tryParse(Get.parameters['gameId'] ?? '') ?? 0;

    dynamicId.value = gameId;

    commentController = GameCommentController(gameId: gameId);
    selectedComment.listen((value) {
      if (value != null) {
        defaultText.value = '回复@${value.nickname}';
      } else {
        defaultText.value = '请输入…';
      }
    });
  }

  void toBuy() async {
    var success = await LoadingView.singleton.wrap(
        context: Get.context!,
        color: COLOR.white,
        asyncFunction: () async {
          return await Api.toBuyGame(gameId);
        });

    if (success) {
      detail.value.buyGame = true;
      detail.refresh();
      buySuccess();
      //更新一下金币余额 用户信息
      userService.updateAll();
    } else {
      buyFailed();
    }
  }

  void unlockGame() {
    if (detail.value.buyGame == true) {
      buySuccess();
    } else {
      showToPayDialog(
          buyType: BuyVideoType.game,
          originPrice: detail.value.priceGold ?? 0,
          Get.context!,
          onRecharge: () => Get.toWallet(),
          onMask: () => SmartDialog.dismiss(),
          onPay: () => toBuy());
    }
  }

  void buyFailed() {
    showPayFailedDialog(
      Get.context!,
      onRightButton: () => Get.toWallet(),
      onMask: () => SmartDialog.dismiss(),
    );
  }

  void buySuccess() {
    _showLinkDialog();
  }

  void _showLinkDialog() {
    SmartDialog.show(
      alignment: Alignment.center,
      builder: (context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 286.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: COLOR.color_13141F,
                  borderRadius: BorderRadius.circular(12.w),
                ),
                padding: EdgeInsets.only(bottom: 29.w, top: 21.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: TextView(
                        text: "游戏下载链接",
                        color: COLOR.white,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    26.verticalSpace,
                    TextView(
                      text: detail.value.downUrl ?? "",
                      color: COLOR.white,
                      fontSize: 13.w,
                      textAlign: TextAlign.center,
                    ),
                    12.verticalSpace,
                    if (extractionText.isNotEmpty)
                      TextView(
                        text: extractionText,
                        color: COLOR.white,
                        fontSize: 13.w,
                        textAlign: TextAlign.center,
                      ),
                    45.verticalSpace,
                    Container(
                        alignment: Alignment.center,
                        width: 160.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                            color: COLOR.themeSelectedColor,
                            borderRadius: BorderRadius.circular(20.w)),
                        child: TextView(
                          text: '复制链接',
                          fontSize: 14.w,
                          color: COLOR.white,
                        ).onOpaqueTap(() async {
                          await Clipboard.setData(
                              ClipboardData(text: detail.value.downUrl ?? ""));
                          showToast("复制成功", offsetY: 0.45);
                        }))
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<bool> handleComment() async {
    params.value.parentId = selectedComment.value?.commentId ?? 0;
    params.value.topId = topComment?.commentId ?? 0;
    params.value.gameId = gameId;
    if (params.value.content!.isEmpty && params.value.img!.isEmpty) {
      EasyToast.show('评论内容与图片不能为空');
      return false;
    }

    final result = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await commentController.sendComment(comment: params.value);
      },
    );

    if (result) {
      EasyToast.show(!Get.find<UserService>().isVIP ? "评论成功！" : '评论成功,请等待审核!');
      if (Get.find<UserService>().isVIP) {
        commentController.pagingController.refresh();
      }
    }
    params.value.parentId = 0;
    params.value.topId = 0;
    params.value.content = '';
    params.value.img = '';
    return result;
  }

  Future communityPraise(int gameId, bool isLike) async {
    isLike = !isLike;
    final result = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.gameLike(
          gameId: gameId,
          isLike: isLike,
        );
      },
    );

    if (result) {
      int fakeLikes = detail.value.fakeLikes ?? 0;
      if (isLike) {
        fakeLikes = fakeLikes + 1;
      } else {
        fakeLikes = fakeLikes - 1;
      }
      bool like = detail.value.isLike ?? false;
      detail.update((data) {
        data?.isLike = !like;
        data?.fakeLikes = fakeLikes;
      });
      detail.refresh();
    }
  }
}
