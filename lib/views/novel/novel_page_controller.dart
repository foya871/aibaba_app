import 'package:aibaba_app/model/novel/novel_station.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/comics/comic_catagory.dart';
import 'package:aibaba_app/model/comics/novel_category.dart';
import 'package:aibaba_app/utils/logger.dart';
import 'package:aibaba_app/views/comics/comics_page_tab_controller.dart';
import 'package:aibaba_app/views/novel/novel_page_tab_controller.dart';
import 'package:tuple/tuple.dart';
import '../../../model/comics/comics_book.dart';

class NovelPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;

  final List<Tuple2<String, int>> tabs = const [
    Tuple2('有声小说', 1),
    Tuple2('文字小说', 2),
  ];

  late NovelStation novelStation;

  @override
  void onInit() {
    super.onInit();
    novelStation = Get.arguments["categoryStation"];
    Get.put(NovelTabPageController(novelStation));

    // tabController = TabController(length: tabs.length, vsync: this);
    // for (var e in tabs) {
    //   Get.put(NovelTabPageController(e.item1, e.item2), tag: e.item1);
    // }
  }
}
