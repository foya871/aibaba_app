import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/app_bg_view.dart';
import '../../../components/text_view.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import 'exchange_page_controller.dart';

class ExchangePage extends GetView<ExchangePageController> {
  const ExchangePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
        title: const Text('领取兑换'),
        actions: [
          TextView(
            text: '兑换记录',
            color: COLOR.white,
            fontSize: 14.w,
          ).onOpaqueTap(() => Get.toNamed(Routes.mineExchangeRecord)),
          15.horizontalSpace,
        ],
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.verticalSpace,
          TextView(
            text: '兑换码',
            fontSize: 15.w,
            color: COLOR.white,
            fontWeight: FontWeight.w500,
          ),
          5.verticalSpace,
          _buildInputView(),
          5.verticalSpace,
          TextView(
            text: '每个兑换码只能输入一次',
            fontSize: 13.w,
            color: COLOR.white,
          ),
          20.verticalSpace,
          _buildSubmitButton(),
        ],
      ),
    );
  }

  _buildInputView() {
    return AppBgView(
      height: 44.w,
      radius: 5.w,
      backgroundColor: COLOR.color_2D2D2D,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: TextField(
        controller: controller.codeController,
        style: TextStyle(fontSize: 14.w, color: COLOR.white),
        decoration: InputDecoration(
          hintText: '请输入兑换码 (字母大写)',
          hintStyle: TextStyle(
              fontSize: 14.w, color: COLOR.white.withValues(alpha: 0.6)),
          border: InputBorder.none,
        ),
        cursorColor: COLOR.white,
        keyboardType: TextInputType.text,
      ),
    );
  }

  _buildSubmitButton() {
    return AppBgView(
      height: 40.w,
      radius: 20.w,
      backgroundColor: COLOR.themeSelectedColor,
      text: "立即兑换",
      textSize: 14.w,
      textColor: COLOR.white,
      onTap: () => controller.submit(),
    );
  }
}
