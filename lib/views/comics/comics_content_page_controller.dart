import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/model/comics/comics_chapter.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/http/api/api.dart';

import '../../../components/diolog/loading/loading_view.dart' show LoadingView;
import '../../../model/comics/comics_book.dart';

class ComicsContentPageController extends GetxController with StateMixin<void>{
  var chapter = ChapterList().obs;
  var comics = ComicsBookModel().obs;
  var chapterModel = ComicsChapterModel().obs;
  final scrollController = ScrollController();
  final userService = Get.find<UserService>();


  RxList<ChapterList> chapters = <ChapterList>[].obs;
  RxList<String> imgList = <String>[].obs;

  var curIndex = 0.obs;

  @override
  void onInit() {
    chapter.value = Get.arguments['chapter'];
    comics.value = Get.arguments['comics'];
    chapters.value = Get.arguments['chapters'];
    curIndex.value = Get.arguments['index'];
    super.onInit();
    chapterModel.value = ComicsChapterModel();
  }

  @override
  void onReady() {
    super.onReady();
    getChapterDetail(chapter.value.chapterId ?? 0);
  }

  getChapterDetail(int chapterId) async {
    Api.getChapterDetails(chapterId: chapterId).then((response) {
      if (response != null &&
          response.imgList != null &&
          response.imgList!.isNotEmpty) {
        chapterModel.value = response;
        imgList.value = response.imgList!;
        change(null, status: RxStatus.success());
      }
    });
  }

  fetchChapterDetail(int index) {
    if (!userService.isVIP && index >= 1) {
      showAlertDialog(Get.context!,
          title: "提示",
          message: "开通会员，随意观看",
          rightText: "去开通", onRightButton: () {
            Get.toVip();
          });
      return;
    }
    final selectChapter = chapters[index];
    curIndex.value = index;
    chapter.value = chapters[curIndex.value];
    LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: getChapterDetail(selectChapter.chapterId ?? 0),
    );
  }

  lastChapter() {
    if (curIndex.value > 0) {
      curIndex.value--;
      chapter.value = chapters[curIndex.value];
      getChapterDetail(chapter.value.chapterId ?? 0);
    } else {
      Get.snackbar("提示", "已经是第一话了");
    }
  }

  nextChapter() {
    if (curIndex.value < chapters.length - 1) {
      var tempIndex = curIndex.value;
      if (!userService.isVIP && tempIndex++ >= 1) {
        showAlertDialog(Get.context!,
            title: "提示",
            message: "开通会员，随意观看",
            rightText: "去开通", onRightButton: () {
              Get.toVip();
            });
        return;
      }
      curIndex.value++;
      chapter.value = chapters[curIndex.value];
      getChapterDetail(chapter.value.chapterId ?? 0);
    } else {
      Get.snackbar("提示", "已经是最后一话了");
    }
  }

  ///收藏或者取消收藏
  likeOrCancel(bool isCollect) async {

    final isLike = !isCollect;
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.submitLikeOrCancel(
                  comicsId: comics.value.comicsId ?? 0, isCollect: isLike)
              .then((response) {
            if (response) {
              var comicModel = comics.value;
              comicModel.isLike = isLike;
              if (isLike) {
                comicModel.fakeLikes = (comics.value.fakeLikes ?? 0) + 1;
              } else {
                comicModel.fakeLikes = (comics.value.fakeLikes ?? 0) - 1;
              }
              comics.value = comicModel;
              change(null, status: RxStatus.success());
              notifyChildrens();
            }
          });
        });
  }

  fetchData() {
    getChapterDetail(chapter.value.chapterId ?? 0);
  }
}
