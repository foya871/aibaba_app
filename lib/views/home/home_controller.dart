/*
 * @Author: wangdazhuang
 * @Date: 2025-02-18 21:00:57
 * @LastEditTime: 2025-06-18 16:12:06
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/home/home_controller.dart
 */
import 'dart:async';
import 'dart:math';

import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../event_bus/events/events.dart';
import '../../http/api/api.dart';
import '../../model/classify/classify_models.dart';
import '../../routes/routes.dart';
import '../../services/app_service.dart';
import 'home_common/home_common_logic.dart';
import 'home_common/home_common_page.dart';

class HomePageController extends GetxController
    with GetTickerProviderStateMixin {
  final bool forbidden;
  int? selectedIndex; // 新增：记录当前选中的索引
  var tabs = ["视频", "推荐", "合集", 'AI'];

  //首页顶部三个分类
  late TabController homeTopTabController;

  HomePageController({required this.forbidden});

  static const homeTag = "home";
  static const forbiddenTag = 'forbidden';

  final tabInitIndex = 0.obs;

  var stations = RxList<ClassifyModel>.empty(growable: true).obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  late TabController tabController;
  StreamSubscription? classifyChangeSubs;

  final siteDomain = ''.obs;

  @override
  void onInit() {
    final tab = Get.parameters['home_tab_index'] ?? '0';
    homeTopTabController = TabController(length: tabs.length, vsync: this);

    tabInitIndex.value = int.parse(tab);
    classifyChangeSubs = EventBusInst.listen<EditClassifyEvent>((value) {
      initStationList();
    });

    initStationList();
    super.onInit();
  }

  @override
  void onClose() {
    homeTopTabController.removeListener(() {});
    homeTopTabController.dispose();
    classifyChangeSubs?.cancel();
    super.onClose();
  }

  int get _type => forbidden == true ? 3 : 1;

  initStationList() async {
    final res = await Api.fetchAllClassifyList(classifyType: 1);
    if (res != null) {
      stations.value.clear();
      // stations.add(
      //   ClassifyModel.fromJson(
      //     {"classifyTitle": HomePageController.fixedRank},
      //   ),
      // );
      // stations.add(
      //   ClassifyModel.fromJson(
      //     {"classifyTitle": HomePageController.fixedTuijian},
      //   ),
      // );
      stations.value.addAll(res);
      tabController = TabController(
          length: stations.value.length, vsync: this, initialIndex: 0);
      if (stations.value.isNotEmpty) {
        for (var e in stations.value) {
          Get.put(HomeCommonLogic(model: e), tag: e.classifyTitle);
        }
      }
    }
  }

  void switchToTabForStation(ClassifyModel station) {
    int index = stations.value.indexOf(station);
    if (index != -1 && tabController.index != index) {
      tabController.animateTo(index);
      selectedIndex = index;
    }
  }

  void toReward() {
    // Get.toNamed(Routes.reward);
  }
}
