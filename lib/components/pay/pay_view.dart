import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../generate/app_image_path.dart';
import 'model/recharge_type_model.dart';
import 'pay_enum.dart';

/// 支付列表控件，仅只做支付列表
/// 具体UI样式排版可根据UI改动
class PayView extends StatefulWidget {
  final List<RechargeTypeModel> payType; //支付类型
  final double? balance; //余额
  final bool isShowBalance; //是否显示余额
  final bool isAddBalancePay; //是否添加余额支付
  final bool isDefaultSelectedFirst; //是否默认选中第一个
  final bool isShowNotPayType; //是否显示没有支付方式
  final Function(PayTypeEnum purType)? onPaySelected; //选择的支付类型回调
  final Function()? onPaySuccess; //成功后才回调

  const PayView({
    super.key,
    required this.payType,
    this.balance,
    this.isShowBalance = true,
    this.isAddBalancePay = true,
    this.isDefaultSelectedFirst = true,
    this.isShowNotPayType = true,
    this.onPaySelected,
    this.onPaySuccess,
  });

  @override
  State<PayView> createState() => PayViewState();
}

class PayViewState extends State<PayView> {
  late List<RechargeTypeModel> payType; //支付类型
  final currentPayType = RechargeTypeModel.empty().obs;

  @override
  void initState() {
    super.initState();
    payType = widget.payType;
    if (widget.isAddBalancePay) {
      if (!payType.any((element) => element.payMent == '0001')) {
        payType.add(RechargeTypeModel.balance());
      }
    }

    if (widget.isDefaultSelectedFirst) {
      currentPayType.value = payType.first;
      widget.onPaySelected?.call(_getPayType(currentPayType.value));
    }
  }

  PayTypeEnum _getPayType(RechargeTypeModel model) {
    switch (model.payMent) {
      case '0001':
        return PayTypeEnum.balance;
      case '1001':
        return PayTypeEnum.alipay;
      case '1002':
        return PayTypeEnum.wechat;
      case '1003':
        return PayTypeEnum.unionPay;
      default:
        return PayTypeEnum.unKnown;
    }
  }

  @override
  void didUpdateWidget(PayView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.payType != oldWidget.payType) {
      payType = widget.payType;
      if (widget.isAddBalancePay) {
        if (!payType.any((element) => element.payMent == '0001')) {
          payType.add(RechargeTypeModel.balance());
        }
      }

      if (widget.isDefaultSelectedFirst) {
        currentPayType.value = payType.first;
        widget.onPaySelected?.call(_getPayType(currentPayType.value));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    logger.d(payType.length);
    return payType.isEmpty
        ? widget.isShowNotPayType
            ? _buildNotPayTypeView()
            : const SizedBox.shrink()
        : payType.isNotEmpty
            ? SizedBox(
                width: double.infinity,
                child: Wrap(
                  spacing: 6.w,
                  runSpacing: 6.w,
                  alignment: WrapAlignment.start,
                  children: payType
                      .map(
                        (rechargeType) => GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            currentPayType.value = rechargeType;
                            widget.onPaySelected
                                ?.call(_getPayType(currentPayType.value));
                          },
                          child: Obx(
                            () => _buildPayOptionsItemView(
                              rechargeType,
                              currentPayType.value == rechargeType,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ).marginHorizontal(10.w)
            : const SizedBox.shrink();
  }

  /// 没有支付方式
  _buildNotPayTypeView() {
    return Container(
      width: double.infinity,
      height: 50.w,
      alignment: Alignment.center,
      child: Text(
        "暂无支付方式",
        style: TextStyle(color: Colors.grey, fontSize: 14.w),
      ),
    );
  }

  /// 支付选项Item
  _buildPayOptionsItemView(RechargeTypeModel rechargeType, bool isSelected) {
    String payIcon;
    if (rechargeType.isAlipay) {
      payIcon = isSelected
          ? AppImagePath.mine_pay_ali_checked
          : AppImagePath.mine_pay_ali_unchecked;
    } else if (rechargeType.isWechat) {
      payIcon = isSelected
          ? AppImagePath.mine_pay_wechat_checked
          : AppImagePath.mine_pay_wechat_unchecked;
    } else {
      payIcon = isSelected
          ? AppImagePath.mine_pay_balance_checked
          : AppImagePath.mine_pay_balance_unchecked;
    }

    return AppBgView(
      width: 172.w,
      height: 47.w,
      imagePath: payIcon,
      fit: BoxFit.fill,
      child: rechargeType.isBalance
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '钱包余额',
                  style: TextStyle(
                    color: COLOR.color_FFCC02,
                    fontSize: 13.w,
                  ),
                ),
                Text(
                  widget.balance?.toStringAsFixed(2) ?? '0.00',
                  style: TextStyle(
                    color: COLOR.color_FFCC02,
                    fontSize: 13.w,
                  ),
                ),
              ],
            )
          : const SizedBox.shrink(),
    );
  }
}
