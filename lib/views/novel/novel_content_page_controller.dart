import 'dart:convert';
import 'dart:typed_data';

import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/novel/novel_chapters_details_model.dart';
import 'package:aibaba_app/utils/logger.dart';

import '../../model/novel/novel_details_model.dart';

class NovelContentPageController extends GetxController with StateMixin<void> {
  final userService = Get.find<UserService>();

  final getArguments = Get.arguments;
  var fictionId = 0.obs;
  final ScrollController novelContentScrollController = ScrollController();
  var novelDetails = NovelDetail().obs;
  RxList<Chapters> chapters = <Chapters>[].obs;
  var novelChaptersDetailsModel = NovelChaptersDetailsModel().obs;

  var currentChapter = 0.obs;
  RxList<String> novelContents = <String>[].obs;

  @override
  void onInit() {
    fictionId.value = getArguments['fictionId'] ?? 0;
    currentChapter.value = getArguments['chapterIndex'] ?? 0;
    super.onInit();
    initData();
  }

  initData() async {
    // SmartDialog.showLoading(msg: '加载中...');
    await getNovelDetails();
    // getNovelChapterDetails();
  }

  bool checkIsVIPCanRead(int index) {
    if (!userService.isVIP && index >= 1) {
      showAlertDialog(Get.context!,
          title: "提示",
          message: "开通会员，随意观看",
          rightText: "去开通", onRightButton: () {
            Get.toVip();
          });
      return false;
    }
    return true;
  }

  setChapterIndexAndLoad(int index) async {

    novelContentScrollController.jumpTo(0);
    currentChapter.value = index;
    getNovelChapterDetails();
  }

  /// 小说详情
  getNovelDetails() async {
    try {
      final response = await Api.getFictionDetails(fictionId: fictionId.value);
      if (response != null) {
        novelDetails.value = response;
        chapters.value = novelDetails.value.chapters ?? [];
        getNovelChapterDetails();
      }
    } catch (e) {
      logger.e(e);
      SmartDialog.dismiss();
      change(null, status: RxStatus.error());
    }
  }

  /// 小说章节详情
  getNovelChapterDetails() async {
    final chapter = chapters[currentChapter.value];
    try {
      final response = await Api.getNovelChapterDetails(
        fictionId: fictionId.value,
        chapterId: chapter.chapterId,
        chapterNum: chapter.chapterNum,
      );
      if (response != null) {
        novelChaptersDetailsModel.value = response;
        await getNoveContent(novelChaptersDetailsModel.value.playPath ?? "");
      }
    } catch (e) {
      Get.back();
    } finally {
      change(null, status: RxStatus.success());
      SmartDialog.dismiss();
    }
  }

  /// 根据小说章节获取小说内容
  getNoveContent(String fictionUrl) async {
    const firstLength = 100;
    const String keyyyy = 'a';
    final key = utf8.encode(keyyyy);

    try {
      final response = await Dio()
          .get(fictionUrl, options: Options(responseType: ResponseType.bytes));
      if (response.statusCode == 200) {
        Uint8List novelContent = response.data;
        for (int i = 0; i < firstLength; i++) {
          novelContent[i] ^= key[i % key.length];
        }
        String str = const Utf8Decoder().convert(novelContent);
        novelContents.value = _splitText(str, 200);
        change(null, status: RxStatus.success());
      }
    } catch (e) {
      logger.d(e);
    } finally {
      SmartDialog.dismiss();
    }
  }

  List<String> _splitText(String text, int chunkSize) {
    List<String> chunks = [];

    // 如果文本包含换行符，则按换行符分割
    if (text.contains('\n')) {
      chunks = text.split('\n');
    } else {
      // 否则，按指定字数分割
      for (int i = 0; i < text.length; i += chunkSize) {
        int end = (i + chunkSize < text.length) ? i + chunkSize : text.length;
        chunks.add(text.substring(i, end));
      }
    }

    // 重新计算每个段落，确保它们不超过指定字数
    List<String> finalChunks = [];
    for (String chunk in chunks) {
      if (chunk.length > chunkSize) {
        // 如果分割后的段落超过指定字数，再次按字数分割
        for (int i = 0; i < chunk.length; i += chunkSize) {
          int end =
              (i + chunkSize < chunk.length) ? i + chunkSize : chunk.length;
          finalChunks.add(chunk.substring(i, end));
        }
      } else {
        finalChunks.add(chunk);
      }
    }

    return finalChunks;
  }

  void likeOrCancel(bool isLike) async {
    isLike = !isLike;
    LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        final ok = await Api.novelSubmitLikeOrCancel(
          isLike: isLike,
          fictionId: novelDetails.value.fictionId?? 0,
        );
        if (!ok) return;
        var value = novelDetails.value;
        value.isLike = isLike;
        if (isLike) {
          value.fakeLikes = value.fakeLikes! + 1;
        } else {
          value.fakeLikes = value.fakeLikes! - 1;
        }
        novelDetails.value = value;
        change(null, status: RxStatus.success());
        notifyChildrens();
      },
    );
  }

  lastChapter() {
    if (currentChapter.value > 0) {
      currentChapter.value--;
      setChapterIndexAndLoad(currentChapter.value ?? 0);
    } else {
      Get.snackbar("提示", "已经是第一话了");
    }
  }

  nextChapter() {
    if (currentChapter.value < chapters.length - 1) {
      var tempIndex = currentChapter.value;
      if (!userService.isVIP && tempIndex++ >= 1) {
        showAlertDialog(Get.context!,
            title: "提示",
            message: "开通会员，随意观看",
            rightText: "去开通", onRightButton: () {
              Get.toVip();
            });
        return;
      }
      currentChapter.value++;
      setChapterIndexAndLoad(currentChapter.value?? 0);
    } else {
      Get.snackbar("提示", "已经是最后一话了");
    }
  }

  fetchData() {
    getNovelChapterDetails();
  }
}
