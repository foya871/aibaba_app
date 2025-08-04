import 'package:flutter/cupertino.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/http/api/api.dart';

import 'package:aibaba_app/utils/color.dart';

import '../../components/diolog/loading/loading_view.dart';
import '../../components/easy_toast.dart';
import '../../components/image_view.dart';
import '../../components/popup/dialog/future_loading_dialog.dart';
import '../../model/portray/portray_detail_model.dart';
import '../../services/user_service.dart';
import '../../utils/file_downloader.dart';
import '../../utils/logger.dart';

class PortrayDetailController extends GetxController {
  final userService = Get.find<UserService>();
  final PageController pageController = PageController();

  var isScrollable = true.obs;

  var portrayId = 0;
  var detail = PortrayDetailModel.fromJson({}).obs;
  var pictures = <CustomImageViewProvider>[].obs;
  var currentPage = 0.obs;

  Future<void> initDetail() async {
    portrayId = int.tryParse(Get.parameters['portrayId'] ?? '') ?? 0;
    final result = await Api.fetchPortrayDetailById(portrayId);
    if (result != null) {
      detail.value = result;
      pictures.addAll(result.imgList?.map((item) {
            return CustomImageViewProvider(item);
          }) ??
          []);
      update();
    }
  }

  @override
  void onReady() {
    super.onReady();
    addListenerPage();
    LoadingView.singleton.wrap(
        context: Get.context!,
        background: COLOR.color_111316,
        asyncFunction: () async {
          return await initDetail();
        });
  }

  @override
  void onClose() {
    super.onClose();
    pageController.dispose();
  }

  // 点赞
  void like() async {
    var success = await LoadingView.singleton.wrap<bool>(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.likePortray(
              portrayId, !(detail.value.isLike ?? false));
        });
    if (success) {
      detail.value.isLike = !(detail.value.isLike ?? false);
      var num = detail.value.isLike == true ? 1 : -1;
      detail.value.fakeLikeNum = (detail.value.fakeLikeNum ?? 0) + num;
      showToast(detail.value.isLike == true ? "点赞成功" : "取消成功");
    }
    detail.refresh();
  }

  // 下载
  void download() {
    if (userService.isVIP) {
      _saveFile();
    } else {
      showToOpenVipDialog(Get.context!);
    }
  }

  void _saveFile() async {
    var url = pictures[currentPage.value].url;
    final result = await FutureLoadingDialog.progress(
      (_) => filedownloader.downloadMediaToGallery(
        url,
        onProgress: _.updateProgress,
      ),
      tips: '下载中...',
    ).show();
    if (result == null || result == FileDownloaderResult.fail) {
      EasyToast.show('保存失败');
      return;
    } else {
      logger.d('downloading...');
    }
    if (url.isNotEmpty) {
      EasyToast.show('保存成功');
    }
  }

  //监听page的变化
  void addListenerPage() {
    ever(currentPage, (value) {
      checkVipStatus(value);
    });
  }

  //VIP
  void checkVipStatus(int value) {
    isScrollable.value = true;
    if (value >= 3) {
      if (!userService.isVIP) {
        isScrollable.value = false;
        //显示VIP弹框并且关闭滑动
        showToOpenVipDialog(Get.context!,
            clickMaskDismiss: false, showClose: true, onDismiss: (keepPage) {
          if (!keepPage) {
            //这里的onDismiss会在动画之前,需要增加一个延迟
            Future.delayed(SmartDialog.config.custom.animationTime, Get.back);
          }
        }, onPayClose: () {
          checkUserStatus();
        });
      }
    }
  }

  void checkUserStatus() async {
    await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await userService.updateAll();
        });
    checkVipStatus(currentPage.value);
  }

  void onShow() {
    checkVipStatus(currentPage.value);
    logger.d("onShow");
  }
}
