import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../http/api/api.dart';
import '../../model/classify/classify_models.dart';

class DouYinPageController extends GetxController
    with StateMixin, GetSingleTickerProviderStateMixin {
  ClassifyModel? discoverClassify;
  late final tabs = ['推荐'];
  static const tabIndexRec = 0;
  static const tabIndexDiscover = 1;

  TabController? tabController;

  Future<void> fetchDiscoverClassify() async {
    final classifyList = await Api.fetchShortClasifyList();
    discoverClassify = classifyList?.firstOrNull;
    if (discoverClassify != null) {
      tabs.add(discoverClassify!.classifyTitle);
    }
    tabController?.dispose();
    tabController = TabController(length: tabs.length, vsync: this);
    change(null, status: RxStatus.success());
  }

  @override
  void onInit() {
    super.onInit();
    fetchDiscoverClassify();
  }

  @override
  void onClose() {
    tabController?.dispose();
    super.onClose();
  }
}
