/*
 * @Author: wangdazhuang
 * @Date: 2025-01-15 18:39:28
 * @LastEditTime: 2025-02-21 13:43:59
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/main/bindings/main_bindings.dart
 */
import 'package:aibaba_app/views/find/home_find_controller.dart';
import 'package:aibaba_app/views/partner/partner_controller.dart';
import 'package:aibaba_app/views/waiwang/wai_wang_page_controller.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/views/community/community_page_controller.dart';
import 'package:aibaba_app/views/home/home_bindings.dart';

import '../../../services/app_service.dart';
import '../../home/home_controller.dart';
import '../../mine/mine_page_controller.dart';
import '../../shi_pin/common/shi_pin_tab/shi_pin_tab_factory.dart';
import '../controllers/main_controller.dart';

class MainBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    //合作伙伴
    Get.put(PartnerController());

    Get.put(HomePageController(forbidden: false));
    Get.put(HomeFindController());
    Get.put(CommunityPageController());
    Get.lazyPut<MinePageController>(() => MinePageController());

    // AiHomePageBindinds().dependencies();
    Get.lazyPut<WaiWangPageController>(() => WaiWangPageController());

    HomePageBinding().dependencies();
    final appService = Get.find<AppService>();
    if (appService.hasForbidden) {
      ShiPinTabFactory.bind(appService.forbiddenClassify!);
    }
  }
}
