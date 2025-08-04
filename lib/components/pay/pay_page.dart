import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/pay/pay_utils.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../services/user_service.dart';
import '../app_bg_view.dart';
import 'model/recharge_type_model.dart';
import 'pay_enum.dart';
import 'pay_view.dart';

class PayPage extends StatefulWidget {
  final double amount; //支付金额
  final int payId; //购买的ID
  //购买类型 (1-常规充值; 2-购买VIP; 3-购买金币; 4-购买门票; 5-购买AI_VIP会员)
  final PurTypeEnum purType; //购买类型
  final List<RechargeTypeModel> payType; //支付类型
  final bool isShowBalance; //是否显示余额
  final bool isAddBalancePay; //是否添加余额支付
  final bool isDefaultSelectedFirst; //是否默认选中第一个
  final bool isShowNotPayType; //是否显示没有支付方式
  final Function(PayTypeEnum purType)? onPaySelected; //选择的支付类型回调
  final Function()? onPaySuccess; //成功后才回调
  const PayPage({
    super.key,
    required this.amount,
    required this.payId,
    required this.purType,
    required this.payType,
    this.isShowBalance = true,
    this.isAddBalancePay = true,
    this.isDefaultSelectedFirst = true,
    this.isShowNotPayType = true,
    this.onPaySelected,
    this.onPaySuccess,
  });

  @override
  State<PayPage> createState() => _PayPageState();
}

class _PayPageState extends State<PayPage> {
  final userService = Get.find<UserService>();
  var currentPayType = PayTypeEnum.unKnown;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const Spacer(),
            ImageView(
              src: AppImagePath.app_default_close,
              width: 30.w,
              height: 30.w,
            ).onOpaqueTap(() => Get.back()),
            10.horizontalSpace,
          ],
        ),
        5.verticalSpace,
        AppBgView(
          decoration: BoxDecoration(
            color: COLOR.color_2D2D2D,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.w),
              topRight: Radius.circular(10.w),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              10.verticalSpace,
              TextView(
                text: "选择支付方式",
                fontSize: 15.w,
                color: COLOR.white,
              ),
              10.verticalSpace,
              Container(color: COLOR.color_1F1F1F, height: 1),
              15.verticalSpace,
              _buildPayOptionsView(),
              15.verticalSpace,
              //支付按钮
              _buildBottomView(),
              30.verticalSpace,
            ],
          ),
        ),
        //标题
      ],
    );
  }

  ///支付选项
  _buildPayOptionsView() {
    return PayView(
      payType: widget.payType,
      isShowBalance: widget.isShowBalance,
      isAddBalancePay: widget.isAddBalancePay,
      isDefaultSelectedFirst: widget.isDefaultSelectedFirst,
      isShowNotPayType: widget.isShowNotPayType,
      balance: userService.assets.bala ?? 0,
      onPaySelected: (payType) {
        currentPayType = payType;
        widget.onPaySelected?.call(payType);
      },
    );
  }

  _buildBottomView() {
    return AppBgView(
      backgroundColor: COLOR.themeSelectedColor,
      height: 40.w,
      radius: 20.w,
      text: "¥${widget.amount} 立即支付",
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      onTap: () {
        PayUtils.startPay(
          amount: widget.amount,
          payId: widget.payId,
          purType: widget.purType,
          payType: currentPayType,
          balance: userService.assets.bala ?? 0,
          onSuccess: () {
            userService.updateAll();
            widget.onPaySuccess?.call();
            Get.back();
          },
        );
      },
    );
  }
}
