import 'package:aibaba_app/model/comics/comics_classify.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:logger/logger.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/comics/comic_catagory.dart';
import 'package:aibaba_app/model/comics/comics_stations.dart';
import 'package:aibaba_app/utils/logger.dart';
import 'package:tuple/tuple.dart';
import '../../../model/comics/comics_book.dart';

class ComicsStationController extends GetxController
    with GetTickerProviderStateMixin {
  final EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;

  // 新增 tag 参数
  final String tag;

  // 新增 category 参数
  final ComicsClassify category;

  RxList<ComicCategory> categoryStation = <ComicCategory>[].obs;
  var comicCategoryByClassMarkMap = Map<String, List<ComicsBookModel>>();


  // 修改构造函数，新增 category 参数，并通过 category.categoryName 初始化 tag
  ComicsStationController({required this.category})
      : tag = category.title!;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getClassDataAndStationData();
  }

  void getClassDataAndStationData() async {
    var comicCategoryByClassMark = await Api.getComicCategoryByClassMark(1);
    // 1、根据 comicCategoryByClassMark 分别请求findList，2、将结果复制到map集合中
    for (var comicCategory in comicCategoryByClassMark) {
      comicCategoryByClassMarkMap[comicCategory.categoryName!] =
          await Api.getHotComicsByStation(
              orderType: 1,
              page: 1,
              categoryId: comicCategory.categoryId ?? 0,
              pageSize: 9
          );
    }
    categoryStation.value = comicCategoryByClassMark;
  }



  /// 获取指定 tab 页数据
  // void getHttpData({required int tabIndex, bool isRefresh = false}) {
  //   if (isRefresh) {
  //     pageIndexMap[tabIndex] = 1;
  //     pagingControllers[tabIndex]!.refresh();
  //   }
  //   Api.getHotComics(
  //       orderType: tabIndex,
  //       page: pageIndexMap[tabIndex]!,
  //       categoryId: category.categoryId ?? 0)
  //       .then((response) {
  //     if (response.isNotEmpty) {
  //       pagingControllers[tabIndex]!
  //           .appendPage(response, pageIndexMap[tabIndex]!);
  //       pageIndexMap[tabIndex] = pageIndexMap[tabIndex]! + 1;
  //     } else {
  //       pagingControllers[tabIndex]!.appendLastPage([]);
  //     }
  //   });
  // }
}
