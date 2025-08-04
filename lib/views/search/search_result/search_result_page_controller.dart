import 'dart:math';

import 'package:aibaba_app/model/collection/collection_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../../../http/api/api.dart';
import '../../../model/comics/comics_book.dart' show ComicsBookModel;
import '../../../model/community/community_model.dart' show CommunityModel;
import '../../../model/game/game_cell_model.dart';
import '../../../model/novel/novel_list.dart' show NovelList;
import '../../../model/portray/portray_cell_model.dart' show PortrayCellModel;
import '../../../model/video_base_model.dart' show VideoBaseModel;
import '../../../services/storage_service.dart';


class SearchResultPageController extends GetxController
    with GetSingleTickerProviderStateMixin{

  EasyRefreshController refreshController = EasyRefreshController();
  final service = Get.find<StorageService>();
  String keyWord = "";
  late TabController tabController;

//1-视频，2-抖音，3-合集，4-帖子，5-游戏，6-写真，7-小说

  List<(String, int)> tabs = [
    // ('视频', 1),
    // ('抖音', 2),
    // ('帖子', 3),
    // ('漫画', 4),
    // ('写真', 5),
    // ('小说', 6),
    ('视频', 1),
    ('抖音', 2),
    ('合集', 3),
    ('帖子', 4),
    ('游戏', 5),
    ('写真', 6),
    ('小说', 7),
  ];
  final Map<int, PagingController<int, dynamic>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
    4: PagingController(firstPageKey: 1),
    5: PagingController(firstPageKey: 1),
    6: PagingController(firstPageKey: 1),
    7: PagingController(firstPageKey: 1),
  };
  Map<int, int> pageIndex = {
    1: 1,
    2: 1,
    3: 1,
    4: 1,
    5: 1,
    6: 1,
    7: 1,
  };
  @override
  void onInit() {
    keyWord = Get.arguments['keyWord'];
    tabController = TabController(length: tabs.length, vsync: this)..addListener((){

      if (tabController.indexIsChanging) return;
      // getHttpData(isRefresh: true, tabIndex: tabController.index);



    });
    super.onInit();
  }
  List<VideoBaseModel> list1=[];
  List<VideoBaseModel> list2=[];
  List<CollectionItem> list3=[];
  List<CommunityModel> list4=[];
  List<GameCellModel> list5=[];
  List<PortrayCellModel> list6=[];
  List<NovelList> list7=[];
  getHttpData({required bool isRefresh, required int tabIndex}) {
    if (isRefresh) {
      pageIndex[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }
    Api.fetchSearchKeyWord(page: pageIndex[tabIndex]??1,pageSize: 30,searchType:tabIndex, searchWord: keyWord)    .then((response) {
      Get.log("===========>返回数据 ${response}");

        list1= ( (response["videoList"]??[]) as List).map((e)=>VideoBaseModel.fromJson(e)).toList();
        list2= ( (response["videoList"]??[]) as List).map((e)=>VideoBaseModel.fromJson(e)).toList();
        list3= ( (response["collectionList"]??[]) as List).map((e)=>CollectionItem.fromJson(e)).toList();
        list4= ( (response["dynamicList"]??[]) as List).map((e)=>CommunityModel.fromJson(e)).toList();
        list5= ( (response["gameList"]??[]) as List).map((e)=>GameCellModel.fromJson(e)).toList();
        list6= ( (response["portrayList"]??[]) as List).map((e)=>PortrayCellModel.fromJson(e)).toList();
        list7= ( (response["fictionList"]??[]) as List).map((e)=>NovelList.fromJson(e)).toList();

        if (tabIndex == 1 || tabIndex == 2) {
          if (list1.isNotEmpty) {
            pagingControllers[tabIndex]!
                .appendPage(list1, pageIndex[tabIndex]!);
            pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
          } else {
            pagingControllers[tabIndex]!.appendLastPage([]);
          }
        }
        if (tabIndex == 3) {
          if (list3.isNotEmpty) {
            pagingControllers[tabIndex]!
                .appendPage(list3 ?? [], pageIndex[tabIndex]!);
            pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
          } else {
            pagingControllers[tabIndex]!.appendLastPage([]);
          }
        }
        if (tabIndex == 4) {
          if (list4.isNotEmpty) {
            pagingControllers[tabIndex]!
                .appendPage(list4?? [], pageIndex[tabIndex]!);
            pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
          } else {
            pagingControllers[tabIndex]!.appendLastPage([]);
          }
        }
        if (tabIndex == 5) {
          if (list5.isNotEmpty) {
            pagingControllers[tabIndex]!
                .appendPage(list5 ?? [], pageIndex[tabIndex]!);
            pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
          } else {
            pagingControllers[tabIndex]!.appendLastPage([]);
          }
        }
        if (tabIndex == 6) {
          if (list6.isNotEmpty) {
            pagingControllers[tabIndex]!
                .appendPage(list6?? [], pageIndex[tabIndex]!);
            pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
          } else {
            pagingControllers[tabIndex]!.appendLastPage([]);
          }
        }
        if (tabIndex == 7) {
          if (list7.isNotEmpty) {
            pagingControllers[tabIndex]!
                .appendPage(list7?? [], pageIndex[tabIndex]!);
            pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
          } else {
            pagingControllers[tabIndex]!.appendLastPage([]);
          }
        }
    });

  }


}
