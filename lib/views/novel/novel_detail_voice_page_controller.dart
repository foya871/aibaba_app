import 'package:get/get.dart';
import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:http_service/http_service.dart';

import '../../components/diolog/loading/loading_view.dart';
import '../../http/api/api.dart';
import '../../model/novel/novel_chapters_details_model.dart';
import '../../model/novel/novel_details_model.dart';
import '../../model/novel/novel_list.dart';
import '../../services/user_service.dart';
import '../../utils/consts.dart';
import '../../utils/utils.dart';
import 'novel_audio_player.dart';

class NovelDetailVoicePageController extends GetxController
    with StateMixin<void> {
  late int fictionId;
  late NovelDetail novelDetail;
  final recommends = <NovelList>[];
  final curChapterIndex = 0.obs;
  final chapterDetail = NovelChaptersDetailsModel().obs;
  final audioPlayerController = NovelAudioPlayerController();

  List<Chapters> get chapters => novelDetail.chapters ?? [];
  UserService get userService => Get.find<UserService>();

  ///通过章节获取详情
  Future<NovelChaptersDetailsModel?> fetchAudioDetailByChapterId(
      {required int chapterId,
      required int chapterNum,
      required int fictionId}) async {
    try {
      final resp = await httpInstance.get(
        url: "fiction/base/chapterInfo",
        complete: NovelChaptersDetailsModel.fromJson,
        queryMap: {
          "chapterId": chapterId,
          "chapterNum": chapterNum,
          "fictionId": fictionId,
        },
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  bool get hasNextChapter => curChapterIndex.value < chapters.length - 1;
  bool get hasPrevChapter => curChapterIndex.value > 0;

  void onSkipNext() {
    if (!hasNextChapter) return;
    loadChapterIndex(curChapterIndex.value + 1);
  }

  void onSkipPrev() {
    if (!hasPrevChapter) return;
    loadChapterIndex(curChapterIndex.value - 1);
  }

  void onCompleted() => onSkipNext();

  bool seekChecker() => playChecker();

  bool playChecker() {
    if (userService.isVIP) {
      return true;
    }

    return false;
  }

  Future<void> loadChapterIndex(int index) async {
    curChapterIndex.value = index;
    final chapter = chapters[index];
    final reqIndex = index;
    final resp = await fetchAudioDetailByChapterId(
      chapterId: chapter.chapterId ?? 0,
      chapterNum: chapter.chapterNum ?? 0,
      fictionId: fictionId,
    );
    if (reqIndex != curChapterIndex.value) {
      // 异步过程中，又被改变了
      return;
    }
    if (resp == null) return;
    chapterDetail.value = resp;
    playChecker();
    audioPlayerController.open(resp.audioURL);
  }

  ///收藏或者取消收藏
  Future<void> collectOrCancel(bool isCollect) async {
    isCollect = !isCollect;
    LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        final ok = await Api.novelSubmitCollectOrCancel(
          isCollect: isCollect,
          fictionId: fictionId,
        );
        if (!ok) return;
        novelDetail.isFavorite = isCollect;
        if (isCollect) {
          novelDetail.fakeFavorite = novelDetail.fakeFavorite! + 1;
        } else {
          novelDetail.fakeFavorite = novelDetail.fakeFavorite! - 1;
        }
        change(null, status: RxStatus.success());
      },
    );
  }

  void resetFictionId(int fictionId) {
    this.fictionId = fictionId;
    fetchDetail();
  }

  Future<void> fetchDetail() async {
    change(null, status: RxStatus.loading());
    final detailFuture = Api.getFictionDetails(fictionId: fictionId);
    final recFuture = Api.getRecNovel(
      fictionId: fictionId,
      page: Consts.pageFirst,
    );
    final detailResp = await detailFuture;
    final recResp = await recFuture;
    if (detailResp == null) {
      change(null, status: RxStatus.error());
    } else {
      novelDetail = detailResp;
      recommends.assignAll(recResp);
      if (chapters.isNotEmpty) {
        loadChapterIndex(0);
      }
      change(null, status: RxStatus.success());
    }
  }

  void likeOrCancel(bool isLike) async {
    isLike = !isLike;
    LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        final ok = await Api.novelSubmitLikeOrCancel(
          isLike: isLike,
          fictionId: fictionId,
        );
        if (!ok) return;
        novelDetail.isLike = isLike;
        if (isLike) {
          novelDetail.fakeLikes = novelDetail.fakeLikes! + 1;
        } else {
          novelDetail.fakeLikes = novelDetail.fakeLikes! - 1;
        }
        change(null, status: RxStatus.success());
      },
    );
  }

  @override
  void onInit() {
    super.onInit();
    fictionId = Utils.asType<int>(Get.arguments['fictionId'])!;
    fetchDetail();
  }
}
