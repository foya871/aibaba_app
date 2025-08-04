import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../components/diolog/dialog.dart';
import '../../../http/api/api.dart';

class ExchangePageController extends GetxController {
  TextEditingController codeController = TextEditingController();

  submit() {
    final code = codeController.text.trim();
    if (code.isEmpty) {
      showToast("兑换码不能为空！");
      return;
    }
    Api.redeemVip(code: code).then(
      (value) {
        _showDialog(
          value ? "兑换成功" : "兑换失败",
          value ? "恭喜您成功兑换VIP7天会员" : "兑换码无效",
          value ? ["VIP7天会员"] : [],
        );
      },
    );
  }

  _showDialog(String title, String content, List<String> specifyText) {
    showAlertDialog(
      Get.context!,
      title: title,
      message: content,
      messageSpecifyText: specifyText,
      isSingleButton: true,
      rightImage: AppImagePath.app_default_button_bg_2,
      onRightButton: () {
        // Get.back();
      },
    );
  }
}
