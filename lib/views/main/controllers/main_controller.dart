/*
 * @Author: wangdazhuang
 * @Date: 2024-09-12 10:13:12
 * @LastEditTime: 2025-07-15 09:55:39
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/main/controllers/main_controller.dart
 */
import 'package:get/get.dart';
import 'package:aibaba_app/services/app_service.dart';
import 'package:aibaba_app/services/storage_service.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:http_service/http_service.dart';
import '../../../components/announcement/announcement.dart';
import '../../../http/api/api.dart';
import '../../../model/mine/service_model.dart';

class MainController extends GetxController {
  final userService = Get.find<UserService>();
  static const homeIndex = 0;
  static const video = 1;
  static const forbidden = 2;
  static const live = 3;
  static const community = 4;
  static const mine = 5;

  final currentIndex = 1.obs;

  void changeMainTabIndex(int i) {
    if (i != currentIndex.value) {
      currentIndex.value = i;
      if (Get.find<AppService>().hasForbidden) {
        ///个人中心或者是禁区
        if (i == forbidden) {
          userService.updateAll();
        }
      }

      ///个人中心
      if (i == mine) {
        userService.updateAll();
      }
    }
  }

  ///存储在线客服地址
  void _fetchOnLineApi() async {
    try {
      ServiceModel? resp = await httpInstance.get(
        url: 'news/customer/sign',
        complete: ServiceModel.fromJson,
      );
      if (resp == null) return;
      Get.find<StorageService>().setOneLineApI(resp.signUrl ?? '');
    } catch (_) {}
  }

  ///更新用户信息
  void _updateAll() async {
    Get.find<UserService>().updateAll();
  }

  @override
  void onInit() {
    ///写代码时候老是弹 节约时间就先debugmode屏蔽
    // if (!kDebugMode)
    showAllEntranceAds();
    Api.fetchAILink();
    _fetchOnLineApi();
    _updateAll();
    super.onInit();
  }
}
