import 'dart:io';
import 'dart:typed_data';

import 'package:aibaba_app/components/announcement/announcement.dart';
import 'package:aibaba_app/components/announcement/version_update_box.dart';
import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:aibaba_app/components/upload/upload_enum.dart';
import 'package:aibaba_app/components/upload/upload_model.dart';
import 'package:aibaba_app/components/upload/upload_utils.dart';
import 'package:aibaba_app/generate/app_build_config.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/utils/permissions_utils.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../generate/app_image_path.dart';

class EditPageController extends GetxController {
  final userService = Get.find<UserService>();
  TextEditingController nickNameController = TextEditingController();
  TextEditingController personSignController = TextEditingController();

  var avatar = ''.obs;

  ///标题、值、是否是文本框、是否左边、是否显示右边图标
  RxList<(String, String, bool, bool, bool)> list = [
    ///标题、值、是否是文本框、是否左边、是否显示右边图标
    ("昵称", "", false, true, true),
    ("ID", "", true, true, false),
    ("个人简介", "", false, true, true),
    if (!kIsWeb) ("当前版本", AppBuildConfig.appVersion, true, false, true),
    ("清除浏览缓存", "0MB", true, false, true),
  ].obs;

  var imageCacheSize = "0 M".obs;

  @override
  void onInit() {
    avatar.value = userService.user.logo ?? AppImagePath.app_default_avatar;
    list[0] = ("昵称", userService.user.nickName ?? "", false, true, true);
    list[1] = ("ID", "${userService.user.userId ?? 0}", true, true, false);
    list[2] = ("个人简介", userService.user.personSign ?? '', false, true, true);
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getImageCacheSize();
    startCheckVersion(false);
  }

  onClick(String title) async {
    switch (title) {
      case '头像':
        uploadAvatar();
        break;
      case '当前版本':
        startCheckVersion(true);
        break;
      case '清除浏览缓存':
        clearImageCacheSize();
        break;
      default:
        break;
    }
  }

  /// 上传头像
  uploadAvatar() async {
    final status = await PermissionsUtils.requestPhotosPermission();
    if (!status) {
      showToast("请前往设置打开相册权限");
      return;
    }
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );
    if (result != null) {
      Uint8List bytes = kIsWeb
          ? result.files[0].bytes!
          : await File(result.paths[0]!).readAsBytes();
      final suffix = (result.files[0].name).split('.').last;
      UploadModel model = UploadModel(
        type: UploadType.image,
        path: "",
        status: UploadStatus.queuing,
        progress: 0,
        originBytes: bytes,
        thumbnailImage: bytes,
        fileSuffix: suffix,
      );

      LoadingView.singleton.wrapWidget(
          context: Get.context!,
          asyncFunction: () async {
            final result = await UploadUtils.uploadImage(model, (progress) {});
            if (result != null) {
              avatar.value = result.path;
              model.status = UploadStatus.success;
            }
          });
    }
  }

  /// 获取图片缓存大小
  getImageCacheSize() async {
    ImageCache? imageCache = PaintingBinding.instance.imageCache;
    int byte = imageCache.currentSizeBytes;
    if (byte >= 0 && byte < 1024) {
      imageCacheSize.value = '$byte B';
    }
    if (byte >= 1024 && byte < 1024 * 1024) {
      double size = (byte * 1.0 / 1024);
      String sizeStr = size.toStringAsFixed(2);
      imageCacheSize.value = '$sizeStr KB';
    } else {
      double size = (byte * 1.0 / 1024) / 1024;
      String sizeStr = size.toStringAsFixed(2);
      imageCacheSize.value = '$sizeStr MB';
    }
    list[4] = ("清除浏览缓存", imageCacheSize.value, true, false, true);
  }

  /// 清除图片缓存
  clearImageCacheSize() {
    ImageCache? imageCache = PaintingBinding.instance.imageCache;
    imageCache.clear();
    getImageCacheSize();
  }

  /// 检查版本更新
  startCheckVersion(bool isShowDialog) {
    Api.checkVersion().then((response) async {
      if (response != null && response.hasNewVersion == true) {
        list[3] =
            ("当前版本", "新版本:${response.versionNum ?? ''}", true, false, true);
        if (isShowDialog) {
          String? androidApkURL = await fetchLandMarkURL();
          SmartDialog.show(builder: (_) {
            return VersionUpdateBox(
                model: response, androidApkURL: androidApkURL);
          });
        }
      }
    });
  }

  startSave() {
    final nickName = nickNameController.text.trim();
    final personSign = personSignController.text.trim();
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.modifyInfo(
            logo: avatar.value,
            nickName: nickName,
            personSign: personSign,
          ).then((response) {
            if (response) {
              userService.updateAPIUserInfo();
              Get.back();
            }
          });
        });
  }
}
