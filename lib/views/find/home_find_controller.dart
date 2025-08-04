/*
 * @Author: wangdazhuang
 * @Date: 2025-02-18 21:00:57
 * @LastEditTime: 2025-03-14 16:07:58
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /years_old_16/lib/views/home/home_find_controller.dart
 */
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../model/classify/classify_models.dart';

class HomeFindController extends GetxController
    with GetTickerProviderStateMixin {
  int? selectedIndex; // 新增：记录当前选中的索引

  List<Tab> tabs = const [
    Tab(text: "会员精选"),
    Tab(text: "金币精选"),
    Tab(text: "免费视频"),
    Tab(text: "至尊专区"),
  ];

  //发现顶部三个分类
  late TabController findTopTabController;

  var stations = RxList<ClassifyModel>.empty(growable: true).obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  late TabController tabController;
  StreamSubscription? classifyChangeSubs;

  final siteDomain = ''.obs;

  @override
  void onInit() {
    findTopTabController = TabController(length: 4, vsync: this);
    findTopTabController.addListener(() {
      update();
    });
    super.onInit();
  }

  @override
  void onClose() {
    findTopTabController.removeListener(() {});
    findTopTabController.dispose();
    classifyChangeSubs?.cancel();
    super.onClose();
  }
}
