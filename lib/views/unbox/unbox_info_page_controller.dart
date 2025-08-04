import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/community/archive_model.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UnboxInfoPageController extends GetxController
    with GetTickerProviderStateMixin {
  final user = Get.find<UserService>().user;
  final assets = Get.find<UserService>().assets;

  var hintTxt = ''.obs;
  var content = ''.obs;
  var success = false.obs;

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  var defaultText = ''.obs;

  var archive = ArchiveModel.fromJson({}).obs;

  @override
  void onClose() {
    commTextController.dispose();
    focusNode.dispose();
    super.onClose();
  }

  Future<int?> userArchive(String type) async {
    final result = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.userArchive(
            type: type, accountNo: commTextController.text);
      },
    );

    if (result != null) {
      if (result.code == 200) {
        archive.value = result;
        success.value = true;
      }
      return result.code;
    }
  }
}
