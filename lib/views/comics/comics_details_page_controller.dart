import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:tuple/tuple.dart';

import '../../../components/diolog/dialog.dart';
import '../../../http/api/api.dart';
import '../../../model/comics/comics_book.dart';
import '../../../services/user_service.dart';

// 新增分组信息类
class ChapterGroup {
  final String title;
  final int start;
  final List<ChapterList> chapters;

  ChapterGroup({
    required this.title,
    required this.start,
    required this.chapters,
  });
}

class ComicsDetailsPageController extends GetxController
    with GetSingleTickerProviderStateMixin ,StateMixin<void>{
  final userService = Get.find<UserService>();
  int comicsId = Get.arguments['comicsId'] ?? 0;
  var comics = ComicsBookModel().obs;
  EasyRefreshController refreshController = EasyRefreshController();
  RxList<ChapterList> chapters = <ChapterList>[].obs;
  RxList<ComicsBookModel> recommends = <ComicsBookModel>[].obs;
  var curChapter = 0.obs;

  // 新增分组数据
  RxList<ChapterGroup> groupedChapters = <ChapterGroup>[].obs;

  late TabController tabController;

  var isLike = false.obs;

  int pageIndex = 1;

  final List<Tuple2<String, int>> tabs = const [
    Tuple2('详情', 1),
    Tuple2('目录', 2)
  ];

  var isAscending = true.obs; // 默认正序
  var selectedRangeIndex = 1.obs;
  var selectedRangeGroup = 0.obs;

  get selectedGroupIndex => selectedRangeGroup.value; // 默认选中第一个范围

  void toggleSortOrder() {
    isAscending.value = !isAscending.value;
  }

  @override
  void onInit() {
    comics.value = Get.arguments['comicsModel'];
    // chapters.assignAll(List.generate(120, (index) => ChapterList(
    //   chapterId: index + 1,
    //   chapterTitle: '第 ${index + 1} 章',
    //   chapterNum: index + 1,
    //   coverImg: '',
    // )));

    // 生成分组数据
    // generateGroupedChapters();

    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
  }

  // 修改生成分组数据的方法
  void generateGroupedChapters() {
    List<ChapterGroup> groups = [];
    for (int i = 0; i < chapters.length; i += 50) {
      int end = i + 50 < chapters.length ? i + 50 : chapters.length;
      List<ChapterList> subChapters = chapters.sublist(i, end);
      groups.add(ChapterGroup(
        title: '${i + 1}-$end',
        start: i,
        chapters: subChapters,
      ));
    }
    groupedChapters.assignAll(groups);
  }

  @override
  void onReady() {
    super.onReady();
    getComicsDetails();
    getRecommends(isRefresh: true);
  }

  /// 获取漫画详情
  getComicsDetails() {
    Api.getComicsDetails(comicsId: comicsId).then((response) {
      if (response != null) {
        comics.value = response;
        chapters.assignAll(response.chapterList ?? []);
        change(null, status: RxStatus.success());
      } else {
        change(null, status: RxStatus.error());
      }
    });
  }

  /// 获取推荐漫画
  getRecommends({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      recommends.clear();
    }
    Api.getRecommends(comicsId: comicsId, page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        recommends.addAll(response);
        pageIndex++;
      }
    });
  }

  Future<void> likeOrCancel(bool isCollect) async {
    isCollect = !isCollect;
    LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        final ok = await Api.submitLikeOrCancel(
          isCollect: isCollect,
          comicsId: comicsId,
        );
        if (!ok) return;
        var comicsModel = comics.value;
        comicsModel.isLike = isCollect;
        if (isCollect) {
          comicsModel.fakeLikes = comics.value.fakeLikes! + 1;
        } else {
          comicsModel.fakeLikes = comics.value.fakeLikes! - 1;
        }
        comics.value = comicsModel;
        change(null, status: RxStatus.success());
        notifyChildrens();
      },
    );
  }

  ///收藏或者取消收藏
  collectOrCancel(bool isCollect) async {
    final isLike = !isCollect;
    // this.isLike.value = isLike;
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.submitCollectOrCancel(comicsId: comicsId, isCollect: isLike)
              .then((response) {
            if (response) {
              getComicsDetails();
            }
          });
        });
  }

  showComicsContentByIndex(int index,ChapterList chapter) {
    if (!userService.isVIP && index >= 1) {
      showAlertDialog(Get.context!,
          title: "提示",
          message: "开通会员，随意观看",
          rightText: "去开通", onRightButton: () {
        Get.toVip();
      });
    } else {
      showComicsContent(chapter);
    }
  }

  showComicsContent(ChapterList chapter) {
    // if (!userService.isVIP) {
    //   showAlertDialog(Get.context!,
    //       title: "提示",
    //       message: "开通会员，随意观看",
    //       rightText: "去开通", onRightButton: () {
    //     Get.toVip();
    //   });
    // } else {
    //
    // }

    Get.toComicsContent(
        chapter: chapter, comics: comics.value, chapters: chapters);
  }

  fetchData() {
    getComicsDetails();
    getRecommends(isRefresh: true);
  }
}
