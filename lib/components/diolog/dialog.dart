import 'dart:ui';

import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/rich_text_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/player_new/helper/business.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../utils/enum.dart';
import '../../views/player_new/helper/enums.dart';

///自定义toast
showToast(String message, {double offsetY = 0}) {
  SmartDialog.showToast(
    message,
    alignment: Alignment(0, offsetY),
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          color: COLOR.translucent_50,
          borderRadius: BorderRadius.circular(5.w),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Text(
          message,
          style: TextStyle(
            color: COLOR.white,
            fontSize: 16.w,
          ),
        ),
      );
    },
  );
}

dismiss({String? tag}) async {
  await SmartDialog.dismiss(tag: tag);
}

showAlertDialog(
  BuildContext context, {
  double? width,
  double? height,
  bool isShowClose = false,
  Widget? closeWidget,
  String? closeImage,
  double? closeImageSize,
  Widget? titleWidget,
  String? title,
  TextStyle? titleTextStyle,
  Color? titleTextColor,
  String? message,
  int? messageMaxLines,
  List<String>? messageSpecifyText,
  TextStyle? messageTextStyle,
  TextStyle? messageSpecifyTextStyle,
  Color? messageTextColor,
  Color? messageSpecifyTextColor,
  TextAlign? messageTextAlign,
  Widget? content,
  String leftText = "取消",
  String rightText = "确定",
  TextStyle? leftTextStyle,
  TextStyle? rightTextStyle,
  Color? leftTextColor,
  Color? rightTextColor,
  VoidCallback? onLeftButton,
  VoidCallback? onRightButton,
  Color? leftBgColor,
  Color? rightBgColor,
  String? leftImage,
  String? rightImage,
  bool clickMaskDismiss = false,
  bool isSingleButton = false,
  VoidCallback? onMask,
  Color? backgroundColor,
  String? backgroundImage,
}) {
  SmartDialog.show(
    clickMaskDismiss: clickMaskDismiss,
    onMask: onMask,
    builder: (context) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isShowClose)
            Container(
              width: width ?? 265.w,
              alignment: Alignment.centerRight,
              child: closeWidget ??
                  Image.asset(
                    closeImage ?? AppImagePath.app_default_close,
                    width: closeImageSize ?? 30.w,
                    height: closeImageSize ?? 30.w,
                  ).onTap(() => dismiss()),
            ),
          if (isShowClose) 10.verticalSpace,
          Container(
            width: width ?? 265.w,
            height: height,
            decoration: BoxDecoration(
              color: backgroundColor ?? COLOR.color_2D2D2D,
              borderRadius: BorderRadius.circular(10.w),
              image: backgroundImage != null && backgroundImage.isNotEmpty
                  ? DecorationImage(
                      image: AssetImage(backgroundImage),
                      fit: BoxFit.fill,
                    )
                  : null,
            ),
            padding: EdgeInsets.symmetric(horizontal: 22.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                10.verticalSpace,
                titleWidget ??
                    Text(
                      title ?? "温馨提示",
                      style: titleTextStyle ??
                          TextStyle(
                            color: titleTextColor ?? COLOR.white,
                            fontSize: 18.w,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                10.verticalSpace,
                Container(color: COLOR.color_1F1F1F, height: 1.w),
                15.verticalSpace,
                content ??
                    RichTextView(
                      text: message ?? "",
                      specifyTexts: messageSpecifyText ?? [],
                      style: messageTextStyle ??
                          TextStyle(
                            color: messageTextColor ?? COLOR.white,
                            fontSize: 15.w,
                          ),
                      highlightStyle: messageSpecifyTextStyle ??
                          TextStyle(
                            color:
                                messageSpecifyTextColor ?? COLOR.color_d439fe,
                            fontSize: 15.w,
                          ),
                      textAlign: messageTextAlign ?? TextAlign.center,
                      maxLines: messageMaxLines,
                    ),
                15.verticalSpace,
                Row(
                  children: [
                    Visibility(
                        visible: !isSingleButton,
                        child: Expanded(
                            flex: 1,
                            child: AppBgView(
                              width: double.infinity,
                              height: 40.w,
                              backgroundColor: leftBgColor ?? COLOR.transparent,
                              border: Border.all(
                                  color: COLOR.themeSelectedColor, width: 1.w),
                              imagePath: leftImage,
                              radius: 20.w,
                              text: leftText,
                              textSize: 15.w,
                              textColor:
                                  leftTextColor ?? COLOR.themeSelectedColor,
                              onTap: () async {
                                await dismiss();
                                onLeftButton?.call();
                              },
                            ))),
                    Visibility(
                      visible: !isSingleButton,
                      child: 16.horizontalSpace,
                    ),
                    Expanded(
                        flex: 1,
                        child: AppBgView(
                          width: double.infinity,
                          height: 40.w,
                          backgroundColor:
                              rightBgColor ?? COLOR.themeSelectedColor,
                          imagePath: rightImage,
                          radius: 20.w,
                          text: rightText,
                          textSize: 15.w,
                          textColor: rightTextColor ?? COLOR.white,
                          onTap: () async {
                            await dismiss();
                            onRightButton?.call();
                          },
                        )),
                  ],
                ),
                10.verticalSpace,
              ],
            ),
          ),
        ],
      );
    },
  );
}

/// 显示购买作品弹窗，包含高斯模糊背景和购买信息
///
/// eg:
/// showToPayDialog(Get.context!,
///         originPrice: 100,
///         buyType: BuyVideoType.video,
///         onPay: () {
///
///         },);

///
/// 参数说明：
/// [originPrice] 价格
/// [onRecharge] 金币充值 回调 （可不传，去钱包）
/// [onPay] 立即支付 回调
/// [clickMaskDismiss] 点击遮罩是否关闭弹窗（默认 true）
/// [onMask] 点击遮罩的回调
/// [backType] backType 默认normal 返回会关闭弹框
///  block 拦截返回事件, 不关闭dialog, 也不关闭页面
///  ignore 不拦截返回事件, 返回事件将不会关闭dialog

showToPayDialog(
  BuildContext context, {
  required num originPrice,
  required BuyVideoType buyType,
  VoidCallback? onRecharge,
  VoidCallback? onPay,
  bool clickMaskDismiss = true,
  VoidCallback? onMask,
  VoidCallback? onBack,
  SmartBackType? backType,
}) {
  SmartDialog.show(
    backType: backType,
    alignment: Alignment.center,
    clickMaskDismiss: clickMaskDismiss,
    onMask: onMask,
    builder: (context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: SizedBox(
          width: 265.w,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: ImageView(
                  src: AppImagePath.player_icon_close,
                  height: 30.w,
                  width: 30.w,
                ).onTap(() => dismiss()),
              ),
              5.verticalSpace,
              Container(
                padding: EdgeInsets.only(bottom: 10.w),
                width: 1.sw,
                decoration: BoxDecoration(
                    color: COLOR.color_2D2D2D,
                    borderRadius: BorderRadius.circular(10.w)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 45.w,
                      child: Center(
                        child: TextView(
                          text: buyType.title,
                          fontSize: 18.w,
                          color: COLOR.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Divider(
                      height: 1.w,
                      thickness: 1.w,
                      color: COLOR.color_1F1F1F,
                    ),
                    10.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: TextView(
                            text: '金币余额:',
                            fontSize: 15.w,
                            color: COLOR.white,
                          ),
                        ),
                        TextView(
                          text: Get.find<UserService>().assets.gold.toString(),
                          fontSize: 15.w,
                          color: COLOR.white,
                        )
                      ],
                    ).paddingHorizontal(25.w),
                    10.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: TextView(
                            text: buyType.priceText,
                            fontSize: 15.w,
                            color: COLOR.white,
                          ),
                        ),
                        TextView(
                          text: '$originPrice 金币',
                          fontSize: 15.w,
                          color: COLOR.white,
                        )
                      ],
                    ).paddingHorizontal(25.w),
                    10.verticalSpace,
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 15.w),
                      height: 40.w,
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      decoration: BoxDecoration(
                          color: COLOR.color_444444,
                          borderRadius: BorderRadius.circular(10.w)),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextView(
                              text: '会员福利',
                              fontSize: 14.w,
                              color: COLOR.white,
                            ),
                          ),
                          TextView(
                            text: Business.vipUnLockText(buyType),
                            fontSize: 14.w,
                            color: Business.unLockColor(buyType),
                          ),
                        ],
                      ).onTap(Business.toVIP),
                    ),
                    8.verticalSpace,
                    Dash(
                      direction: Axis.horizontal,
                      length: 230.w,
                      dashLength: 5,
                      dashColor: COLOR.color_1F1F1F,
                    ),
                    8.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: TextView(
                            text: '实际支付',
                            fontSize: 15.w,
                            color: COLOR.white,
                          ),
                        ),
                        TextView(
                          text:
                              '${Business.discountPrice(buyType, originPrice)} 金币',
                          fontSize: 15.w,
                          color: COLOR.color_FA67FF,
                          fontWeight: FontWeight.w500,
                        )
                      ],
                    ).paddingHorizontal(25.w),
                    10.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 113.w,
                          height: 40.w,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: COLOR.color_9E1Db8,
                            ),
                            borderRadius: BorderRadius.circular(20.w),
                          ),
                          child: Center(
                            child: TextView(
                              text: '金币充值',
                              fontSize: 15.w,
                              color: COLOR.color_9E1Db8,
                            ),
                          ),
                        ).onTap(() async {
                          await dismiss();
                          if (onRecharge != null) {
                            onRecharge.call();
                          } else {
                            Get.toWallet();
                          }
                        }),
                        9.horizontalSpace,
                        Container(
                          width: 113.w,
                          height: 40.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.w),
                            image: const DecorationImage(
                                image: AssetImage(
                                    AppImagePath.player_bg_dialog_bottom),
                                fit: BoxFit.fill),
                          ),
                          child: Center(
                            child: TextView(
                              text: '立即支付',
                              fontSize: 14.w,
                              color: COLOR.white,
                            ),
                          ),
                        ).onTap(() async {
                          await dismiss();
                          onPay?.call();
                        }),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// 参数说明：
/// [width] 弹窗宽度，默认 286.w
/// [height] 弹窗高度
/// [titleWidget] 自定义标题组件（可选）
/// [title] 标题文本（默认："支付失败"）
/// [titleTextStyle] 标题样式
/// [titleTextColor] 标题颜色
/// [message] 主提示信息（默认："金币余额不足"）
/// [messageTextStyle] 信息样式
/// [messageTextColor] 信息颜色
/// [messageTextAlign] 信息对齐方式
/// [content] 可选自定义内容组件
/// [leftText] 左按钮文字（默认："取消"）
/// [rightText] 右按钮文字（默认："立即充值"）
/// [leftTextStyle] 左按钮文字样式
/// [rightTextStyle] 右按钮文字样式
/// [leftTextColor] 左按钮文字颜色
/// [rightTextColor] 右按钮文字颜色
/// [onLeftButton] 左按钮点击回调
/// [onRightButton] 右按钮点击回调
/// [leftBgColor] 左按钮背景色
/// [rightBgColor] 右按钮背景色
/// [leftImage] 左按钮背景图
/// [rightImage] 右按钮背景图
/// [clickMaskDismiss] 点击遮罩是否关闭弹窗（默认 false）
/// [isSingleButton] 是否为单按钮模式（隐藏左按钮）
/// [onMask] 点击遮罩的回调
/// [backgroundColor] 弹窗背景颜色
/// [backgroundImage] 弹窗背景图
/// [backType] backType 默认normal 返回会关闭弹框
///  block 拦截返回事件, 不关闭dialog, 也不关闭页面
///  ignore 不拦截返回事件, 返回事件将不会关闭dialog

showPayFailedDialog(
  BuildContext context, {
  double? width,
  double? height,
  Widget? titleWidget,
  String? title,
  TextStyle? titleTextStyle,
  Color? titleTextColor,
  String? message,
  TextStyle? messageTextStyle,
  Color? messageTextColor,
  TextAlign? messageTextAlign,
  Widget? content,
  String leftText = "取消",
  String rightText = "立即充值",
  TextStyle? leftTextStyle,
  TextStyle? rightTextStyle,
  Color? leftTextColor,
  Color? rightTextColor,
  VoidCallback? onLeftButton,
  VoidCallback? onRightButton,
  Color? leftBgColor,
  Color? rightBgColor,
  String? leftImage,
  String? rightImage,
  bool clickMaskDismiss = false,
  bool isSingleButton = false,
  VoidCallback? onMask,
  VoidCallback? onBack,
  Color? backgroundColor,
  String? backgroundImage,
  SmartBackType? backType,
}) {
  SmartDialog.show(
    backType: backType,
    alignment: Alignment.center,
    clickMaskDismiss: clickMaskDismiss,
    onMask: onMask,
    builder: (context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: width ?? 286.w,
          height: height,
          decoration: BoxDecoration(
            color: backgroundColor ?? COLOR.color_13141F,
            borderRadius: BorderRadius.circular(12.w),
            image: backgroundImage != null
                ? DecorationImage(
                    image: AssetImage(backgroundImage),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          padding:
              EdgeInsets.only(left: 16.w, right: 16.w, bottom: 25.w, top: 44.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              titleWidget ??
                  Text(
                    title ?? "支付失败",
                    style: titleTextStyle ??
                        TextStyle(
                          color: titleTextColor ?? COLOR.white,
                          fontSize: 16.w,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
              9.verticalSpace,
              content ??
                  Text(
                    message ?? "金币余额不足",
                    style: messageTextStyle ??
                        TextStyle(
                          color: messageTextColor ?? COLOR.white_70,
                          fontSize: 15.w,
                        ),
                    textAlign: messageTextAlign ?? TextAlign.start,
                  ),
              33.verticalSpace,
              Row(
                children: [
                  Visibility(
                      visible: !isSingleButton,
                      child: Expanded(
                          flex: 1,
                          child: AppBgView(
                            width: double.infinity,
                            height: 40.w,
                            backgroundColor: leftBgColor ?? COLOR.white_10,
                            imagePath: leftImage,
                            radius: 20.w,
                            text: leftText,
                            textSize: 14.w,
                            textColor: leftTextColor ?? COLOR.white_80,
                            onTap: () async {
                              await dismiss();
                              onLeftButton?.call();
                            },
                          ))),
                  Visibility(
                    visible: !isSingleButton,
                    child: 12.horizontalSpace,
                  ),
                  Expanded(
                      flex: 1,
                      child: AppBgView(
                        width: double.infinity,
                        height: 40.w,
                        backgroundColor: rightBgColor ?? COLOR.color_1F7CFF,
                        imagePath: rightImage,
                        radius: 20.w,
                        text: rightText,
                        textSize: 14.w,
                        textColor: rightTextColor ?? COLOR.white,
                        onTap: () async {
                          await dismiss();
                          onRightButton?.call();
                        },
                      )),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// 显示开通会员的中间弹框
///
/// 参数说明：
/// [height] 弹窗高度
/// [onLeftButton] 左按钮点击回调
/// [onRightButton] 右按钮点击回调
/// [clickMaskDismiss] 点击遮罩是否关闭弹窗（默认 true）
/// [onMask] 点击遮罩的回调
/// [backType] backType 默认normal 返回会关闭弹框
///  block 拦截返回事件, 不关闭dialog, 也不关闭页面
///  ignore 不拦截返回事件, 返回事件将不会关闭dialog

showToOpenVipDialog(
  BuildContext context, {
  double? height,
  VoidCallback? onLeftButton,
  VoidCallback? onRightButton,
  bool clickMaskDismiss = true,
  bool showClose = false,
  VoidCallback? onMask,
  Function(bool closePage)? onDismiss,
  VoidCallback? onPaySuccess,
  VoidCallback? onPayClose,
  SmartBackType? backType,
}) {
  var keepPage = false;
  SmartDialog.show(
    backType: backType,
    alignment: Alignment.center,
    clickMaskDismiss: clickMaskDismiss,
    onMask: onMask,
    onDismiss: () {
      onDismiss?.call(keepPage);
    },
    builder: (context) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 320.w,
            height: 352.w,
            padding: EdgeInsets.only(bottom: 7.w),
            alignment: Alignment.bottomCenter,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.w),
                image: const DecorationImage(
                  image: AssetImage(AppImagePath.mine_vip_bg_open_vip),
                  fit: BoxFit.contain,
                )),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ImageView(
                  src: AppImagePath.mine_vip_icon_open_left,
                  width: 91.w,
                  height: 30.w,
                ).onTap(() async {
                  keepPage = true;
                  await dismiss();
                  if (onLeftButton != null) {
                    onLeftButton.call();
                  } else {
                    Get.toVip();
                  }
                }),
                5.horizontalSpace,
                ImageView(
                  src: AppImagePath.mine_vip_icon_open_right,
                  width: 91.w,
                  height: 30.w,
                ).onTap(() async {
                  keepPage = true;
                  await dismiss();
                  if (onRightButton != null) {
                    onRightButton.call();
                  } else {
                    Business.toBuyVip(onPaySuccess, onPayClose);
                  }
                }),
              ],
            ),
          ),
          if (showClose) 10.verticalSpace,
          if (showClose)
            ImageView(
              src: AppImagePath.app_default_close,
              width: 25.w,
              height: 25.w,
            ).onOpaqueTap(() async {
              await SmartDialog.dismiss();
              onDismiss?.call(keepPage);
            })
        ],
      );
    },
  );
}

/// 视频居中弹框
/// param
/// [CenterBusinessType] 弹窗类型
/// [dynamicTexts] 动态文本
/// [onBottomTap] 点击事件

showCommonCenterDialog(
    {required CenterBusinessType type,
    List<String>? dynamicTexts,
    required Function(CenterBusinessType) onBottomTap}) {
  Widget getCenterText(CenterBusinessType type, List<String>? dynamicTexts) {
    var normalStyle = TextStyle(
        color: COLOR.white, fontSize: 15.w, fontWeight: FontWeight.w400);
    // 判断是否有动态文本
    if (type.haveDynamic && dynamicTexts != null) {
      // 拆分：把 %s 替换成 TextSpan
      final parts = type.centerText.split('%s');
      var dynamicStyle = TextStyle(
          color: COLOR.color_d439fe,
          fontSize: 15.w,
          fontWeight: FontWeight.w400);
      // 拼接 TextSpan
      final spans = <TextSpan>[];
      for (int i = 0; i < parts.length; i++) {
        // 先加静态文本
        spans.add(TextSpan(text: parts[i], style: normalStyle));

        // 如果有对应动态文本，插入
        if (i < (dynamicTexts.length)) {
          bool showNormal =
              (i == (dynamicTexts.length) - 1 && dynamicTexts.length > 1);
          spans.add(TextSpan(
              text: dynamicTexts[i],
              style: showNormal ? normalStyle : dynamicStyle));
        }
      }

      return RichText(
        text: TextSpan(children: spans),
      );
    } else {
      // 纯文本直接返回 Text
      return Text(
        type.centerText,
        style: normalStyle,
      );
    }
  }

  SmartDialog.show(
      alignment: Alignment.center,
      builder: (BuildContext context) {
        return SizedBox(
          width: 265.w,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: ImageView(
                  src: AppImagePath.player_icon_close,
                  height: 30.w,
                  width: 30.w,
                ).onTap(() => SmartDialog.dismiss()),
              ),
              if (type.showTopImg)
                ImageView(
                  src: AppImagePath.player_icon_top_gift,
                  width: 61.w,
                  height: 36.w,
                ),
              Container(
                padding: EdgeInsets.only(bottom: 10.w),
                decoration: BoxDecoration(
                    color: COLOR.color_2D2D2D,
                    borderRadius: BorderRadius.circular(10.w)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 45.w,
                      child: Center(
                        child: TextView(
                          text: type.title,
                          fontSize: 18.w,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    Divider(
                      color: COLOR.color_1F1F1F,
                      thickness: 1.w,
                    ),
                    10.verticalSpace,
                    getCenterText(type, dynamicTexts),
                    15.verticalSpace,
                    Container(
                      alignment: Alignment.center,
                      width: 163.w,
                      height: 40.w,
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                        AppImagePath.player_bg_dialog_bottom,
                      ))),
                      child: TextView(
                        textAlign: TextAlign.center,
                        text: type.bottomText,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 15.w,
                            fontWeight: FontWeight.w500),
                      ),
                    ).onOpaqueTap(() async {
                      await SmartDialog.dismiss();
                      onBottomTap.call(type);
                    })
                  ],
                ),
              ),
            ],
          ),
        );
      });
}
