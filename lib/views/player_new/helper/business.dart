import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:aibaba_app/components/pay/model/vip_model.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/utils/enum.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../components/pay/pay_enum.dart';
import '../../../components/pay/pay_page.dart';
import '../../../http/api/api.dart';
import '../../../utils/color.dart';

class Business {
  Business._();

  // ---------------------- 弹框直接购买会员的逻辑 ----------------------
  static void toBuyVip(
    VoidCallback? onPaySuccess,
    VoidCallback? onClose,
  ) async {
    /// 购买会员的逻辑
    var response = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.getVipGoldCards(recommend: true);
        });

    if (response?.vipCardList?.isNotEmpty == true) {
      startPay(response!.vipCardList![0], onPaySuccess, onClose);
    } else {
      showToast('未配置VIP卡片，请联系管理员！');
    }
  }

  ///弹出底部弹框
  static void startPay(
    VipModel model,
    VoidCallback? onPaySuccess,
    VoidCallback? onClose,
  ) {
    Get.bottomSheet(
        isScrollControlled: true,
        isDismissible: true,
        backgroundColor: Colors.transparent,
        PayPage(
          onPaySuccess: onPaySuccess,
          amount: (model.disPrice ?? 0).toDouble(),
          payId: model.cardId ?? 0,
          purType: PurTypeEnum.vip,
          payType: model.types ?? [],
        )).then((value) {
      onClose?.call();
    });
  }

// ---------------------- 金币视频、金币合集购买逻辑 ----------------------

  ///金币解锁文本
  static String vipUnLockText(BuyVideoType type) {
    var service = Get.find<UserService>();
    var isVIP = service.isVIP;
    var discountText = ((service.user.vipGoldVideoDis ?? 0) * 10);
    var collectionNum = service.user.collectionNum ?? 0;

    switch (type) {
      case BuyVideoType.collection:
        return _handleCollectionText(collectionNum, isVIP, discountText);
      case BuyVideoType.video:
        return _handleVideoText(isVIP, discountText);
      case BuyVideoType.community:
        return _handleCommunityText(isVIP, discountText);
      case BuyVideoType.game:
        return _handleCommunityText(isVIP, discountText);
    }
  }

  ///金币解锁颜色
  static Color unLockColor(BuyVideoType type) {
    var service = Get.find<UserService>();
    var collectionNum = service.user.collectionNum ?? 0;

    switch (type) {
      case BuyVideoType.collection:
        return collectionNum > 0 ? COLOR.white : COLOR.color_FFCD75;
      case BuyVideoType.video:
        return COLOR.color_FFCD75;
      case BuyVideoType.community:
        return COLOR.color_FFCD75;
      case BuyVideoType.game:
        return COLOR.color_FFCD75;
    }
  }

  ///解锁合集
  static String _handleCollectionText(
      int collectionNum, bool isVIP, num discountText) {
    if (collectionNum > 0) {
      return "剩余免费次数：$collectionNum";
    } else {
      return _handleVideoText(isVIP, discountText);
    }
  }

  ///解锁视频
  static String _handleVideoText(bool isVIP, num discountText) {
    if (!isVIP) {
      return "开通VIP享受折扣";
    } else {
      return "当前折扣$discountText折";
    }
  }

  ///解锁帖子
  static String _handleCommunityText(bool isVIP, num discountText) {
    if (!isVIP) {
      return "开通VIP享受折扣";
    } else {
      return "当前折扣$discountText折";
    }
  }

  /// 获取折扣价格
  static num discountPrice(BuyVideoType type, num originPrice) {
    var collectionNum = Get.find<UserService>().user.collectionNum ?? 0;
    if (type == BuyVideoType.collection && collectionNum > 0) {
      return 0;
    }

    final discount = Get.find<UserService>().user.vipGoldVideoDis ?? 0;
    if (discount > 0) {
      return originPrice * discount;
    }

    return originPrice;
  }

  /// 金色文本会显示去VIP
  static void toVIP() {
    var collectionNum = Get.find<UserService>().user.collectionNum ?? 0;
    if (collectionNum > 0 != true) {
      Get.toVip();
    }
  }
}
