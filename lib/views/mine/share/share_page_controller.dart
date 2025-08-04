import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/utils/logger.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';

import '../../../http/api/api.dart';

class SharePageController extends GetxController {
  final userService = Get.find<UserService>();

  var isShowShare = false.obs;
  var screenController = ScreenshotController();
  var url = ''.obs;
  var inviteCode = ''.obs;

  @override
  void onInit() {
    inviteCode.value = userService.user.inviteCode ?? "";
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    _getSharedLink();
  }

  _getSharedLink() async {
    Api.getShareLink().then((result) {
      if (result != null) {
        url.value = result.url ?? '';
      }
    });
  }
}
