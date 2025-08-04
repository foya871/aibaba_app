/*
 * @Author: wdz
 * @Date: 2025-06-18 12:00:02
 * @LastEditTime: 2025-06-18 15:47:29
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/community/community_page_controller.dart
 */
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/community/community_topic_model.dart';
import 'package:aibaba_app/model/portray/portray_type_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommunityPageController extends GetxController
    with GetTickerProviderStateMixin {
  late TabController tabController;
  late TabController childTabController;
  late TabController portrayTabController;

  List<Tab> tabs = const [
    Tab(text: '乱伦社区'),
    Tab(text: '涩色黄游'),
    Tab(text: '激情H漫'),
    Tab(text: '极品写真'),
    Tab(text: '幻想黄文'),
  ];

  ///极品写真
  var photographTabs = <PortrayTypeModel>[].obs;
  var topics = <CommunityTopicModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 5, vsync: this);
    childTabController = TabController(length: 5, vsync: this);

    getHotTopic();
    getClass();
  }

  @override
  void onClose() {
    tabController.dispose();
    childTabController.dispose();
    portrayTabController.dispose();
    super.onClose();
  }

  Future getHotTopic() async {
    var result = await Api.getCommunityTopic(page: 1, pageSize: 6, hot: true);

    if (result != null) {
      topics.value = result;
    }
  }

  Future getClass() async {
    var result = await Api.fetchPortrayTypeList();

    photographTabs.add(PortrayTypeModel.add('热门推荐'));
    photographTabs.addAll(result);
    portrayTabController =
        TabController(length: photographTabs.length, vsync: this);
    update();
  }
}
