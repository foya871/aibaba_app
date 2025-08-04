import 'package:aibaba_app/components/image_view.dart';
import 'package:flutter/services.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/app_bar/common_appbar.dart';
import '../../../components/app_bg_view.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';
import 'login_register_page_controller.dart';

class LoginRegisterPage extends GetView<LoginRegisterPageController> {
  const LoginRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: const Text("登录中心")),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                70.verticalSpace,
                Center(
                    child: ImageView(
                        src: AppImagePath.app_default_avatar, height: 45.w)),
                80.verticalSpace,
                _buildTitleView('账号'),
                5.verticalSpace,
                _buildInputView(
                  controller.accountController,
                  '请输入最少至少6位数账号/手机号',
                  false,
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(
                        RegExp(r'[\u4E00-\u9FFF\u3000-\u303F]')),
                    LengthLimitingTextInputFormatter(20)
                  ],
                ),
                6.verticalSpace,
                _buildTitleView('密码'),
                5.verticalSpace,
                _buildInputView(
                    controller.passwordController, '请输入至少6位数密码', true),
              ],
            ),
          ),
        ),
        Row(
          children: [
            if (!controller.isHaveAccount.value)
              Expanded(
                child: AppBgView(
                  height: 44.w,
                  radius: 22.w,
                  imagePath: AppImagePath.app_default_button_bg,
                  text: '注册',
                  textColor: COLOR.white,
                  textSize: 15.w,
                  onTap: () {
                    controller.submit(true);
                  },
                ),
              ),
            15.horizontalSpace,
            Expanded(
              child: AppBgView(
                height: 44.w,
                radius: 22.w,
                imagePath: AppImagePath.app_default_button_bg,
                text: controller.isHaveAccount.value ? '切换登录' : '登录',
                textColor: COLOR.white,
                textSize: 15.w,
                onTap: () {
                  controller.submit(false);
                },
              ),
            ),
          ],
        ).marginHorizontal(15.w),
        50.verticalSpace,
      ],
    );
  }

  _buildTitleView(String title) {
    return TextView(
      text: title,
      fontSize: 16.w,
      color: COLOR.white,
      fontWeight: FontWeight.w500,
    );
  }

  _buildInputView(
    TextEditingController controller,
    String hintText,
    bool obscureText, {
    List<TextInputFormatter>? inputFormatters,
  }) {
    return AppBgView(
      height: 44.w,
      radius: 5.w,
      backgroundColor: COLOR.color_2D2D2D,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: TextStyle(color: COLOR.white, fontSize: 14.w),
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: COLOR.white.withValues(alpha: 0.6)),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
