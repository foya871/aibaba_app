import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/bottom_input_box.dart';
import 'package:aibaba_app/components/circle_image.dart';
import 'package:aibaba_app/components/comment_box/comment_box.dart';
import 'package:aibaba_app/components/comment_box/comment_models.dart';
import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/components/easy_toast.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/utils/enum.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:aibaba_app/views/community/detail/community_detail_page_controller.dart';
import 'package:aibaba_app/views/community/detail/community_info_cell.dart';
import 'package:aibaba_app/views/community/list/community_bottom_cell.dart';
import 'package:aibaba_app/views/community/widget/community_ad.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/ad/ad_enum.dart';

class CommunityDetailPage extends GetView<CommunityDetailPageController> {
  const CommunityDetailPage({super.key});

  Future action() async {
    if (controller.community.value.dynamicMark == 1) {
      showToOpenVipDialog(Get.context!);
    } else if (controller.community.value.dynamicMark == 2) {
      double price = controller.community.value.price ?? 0;
      showToPayDialog(
        Get.context!,
        originPrice: price,
        buyType: BuyVideoType.community,
        onPay: () async {
          var code = await controller.buyDynamic();
          if (code == 200) {
            EasyToast.show('购买成功');
          } else if (code == 1019) {
            chargeDialog();
          }
        },
      );
    }
  }

  Future chargeDialog() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Image.asset(
                AppImagePath.community_dialog_close,
                width: 30.w,
                height: 30.w,
              ).marginOnly(bottom: 10.w).onOpaqueTap(() {
                Navigator.pop(context);
              }),
              Container(
                width: 265.w,
                height: 140.w,
                decoration: BoxDecoration(
                  color: COLOR.color_2D2D2D,
                  borderRadius: BorderRadius.circular(10.w),
                ),
                child: Column(
                  children: <Widget>[
                    Text(
                      '支付失败',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 18.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).marginOnly(top: 10.w),
                    Text(
                      '金币不足暂时无法购买',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 15.w,
                      ),
                    ).marginOnly(top: 20.w),
                    Container(
                      width: 163.w,
                      height: 40.w,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            AppImagePath.community_unlock_btn02,
                          ),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '金币充值',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 15.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ).marginOnly(top: 15.w).onOpaqueTap(() {
                      Get.toWallet();
                    }),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  AppBar _buildAppBar() => CommonAppbar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.white),
        title: Obx(() {
          return Row(
            children: <Widget>[
              CircleImage.network(
                controller.community.value.logo ?? '',
                size: 40.w,
              ).onOpaqueTap(() {
                Get.toBloggerDetail(
                    userId: controller.community.value.userId ?? 0);
              }),
              Text(
                controller.community.value.nickName ?? '',
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w500,
                ),
              ).marginOnly(left: 5.w),
            ],
          );
        }),
        centerTitle: false,
        titleSpacing: 0,
        leadingWidth: 40.w,
        actions: [
          Image.asset(
            controller.community.value.attention == true
                ? AppImagePath.community_attention
                : AppImagePath.community_attention_no,
            width: 55.w,
            height: 24.w,
          ).marginOnly(left: 10.w, right: 10.w).onOpaqueTap(() {
            controller.communityAttention(
                controller.community.value.userId ?? 0,
                controller.community.value.attention ?? false);
          }),
        ],
      );

  _buildTop() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            controller.community.value.title ?? '',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '${Utils.numFmtCh(controller.community.value.fakeWatchTimes ?? 0)}浏览',
                style: TextStyle(
                  color: COLOR.color_7B808E,
                  fontSize: 12.w,
                ),
              ),
              Text(
                '发布时间：${Utils.dateAgo2(controller.community.value.checkAt ?? '')}',
                style: TextStyle(
                  color: COLOR.color_7B808E,
                  fontSize: 12.w,
                ),
              ),
            ],
          ).marginOnly(top: 5.w),
        ],
      ).marginOnly(top: 5.w).sliver;
    });
  }

  _buildContent() {
    return Obx(() {
      return SliverPadding(
        padding: EdgeInsets.only(top: 15.w),
        sliver: SliverList.builder(
            itemCount: controller.communityInfoList.length,
            itemBuilder: (context, index) {
              return CommunityInfoCell(
                community: controller.community.value,
                model: controller.communityInfoList[index],
                pictures: controller.pictures,
                success: () {
                  action();
                },
              );
            }),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        FocusManager.instance.primaryFocus?.unfocus();
        return Future.value(true);
      },
      child: Scaffold(
        appBar: _buildAppBar(),
        body: SafeArea(
          bottom: true,
          child: Stack(
            children: [
              Flex(
                direction: Axis.vertical,
                children: <Widget>[
                  Expanded(
                    child: CustomScrollView(
                      slivers: <Widget>[
                        _buildTop(),
                        _buildContent(),
                        Obx(() {
                          return CommunityBottomCell(
                            model: controller.community.value,
                          ).marginOnly(left: 10.w, right: 10.w).sliver;
                        }),
                        CommunityAd(address: AdApiType.INSERT_ICON)
                            .marginOnly(bottom: 10.w)
                            .sliver,
                        Obx(() {
                          return Text(
                            '全部评论（${controller.community.value.commentNum ?? 0}）',
                            style: TextStyle(
                              color: COLOR.white,
                              fontSize: 14.w,
                              fontWeight: FontWeight.w500,
                            ),
                          ).marginOnly(bottom: 10.w).sliver;
                        }),
                        CommentBox.pagedSliver(
                          controller: controller.commentController,
                          config: const CommentConfig(),
                          callbacks: CommentBoxCallbacks(
                            onCommentTap: () {
                              controller.topComment = null;
                              controller.selectedComment.value = null;
                            },
                            onReplyTap: (topComment, comment) {
                              controller.topComment = topComment;
                              controller.selectedComment.value = comment;
                            },
                            onLoadPage: (page) async {
                              await controller.commentController
                                  .loadComments(page);
                            },
                            loadReplies: (commentId) async {
                              await controller.commentController
                                  .loadReplies(commentId);
                            },
                          ),
                        ),
                      ],
                    ).marginOnly(left: 10.w, right: 10.w),
                  ),
                  Obx(() {
                    return BottomInputBox(
                      hintText: controller.defaultText.value,
                      isLike: controller.community.value.isLike ?? false,
                      fakeLikes: controller.community.value.fakeLikes ?? 0,
                      onLike: (isLike) {
                        controller.communityPraise(
                            controller.dynamicId, isLike);
                      },
                      onSend: (text, image) async {
                        controller.params.value.content = text;
                        controller.params.value.img = image;
                        return await controller.handleComment();
                      },
                    );
                  }),
                ],
              ).onOpaqueTap(() {
                FocusManager.instance.primaryFocus?.unfocus();
              }),
            ],
          ),
        ),
      ),
    );
  }
}
