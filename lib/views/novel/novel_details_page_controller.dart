import 'package:get/get.dart';

import '../../components/diolog/dialog.dart';
import '../../components/diolog/loading/loading_view.dart';
import '../../http/api/api.dart';
import '../../model/novel/novel_details_model.dart';
import '../../model/novel/novel_list.dart';
import '../../routes/routes.dart';
import '../../services/user_service.dart';
import '../../utils/consts.dart';
import '../../utils/utils.dart';

class NovelDetailsPageController extends GetxController with StateMixin<void> {
  late int fictionId;
  late NovelDetail novelDetail;
  final recommends = <NovelList>[];
  final curChapter = 0.obs;

  List<Chapters> get chapters => novelDetail.chapters ?? [];
  UserService get userService => Get.find<UserService>();

  void setChapterIndex(int index) {
    curChapter.value = index;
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

  void toNovelReadContent(Chapters chapter) {
    if (!userService.isVIP) {
      showAlertDialog(Get.context!,
          title: "提示",
          message: "开通会员，随意观看",
          rightText: "去开通", onRightButton: () {
        Get.toVip();
      });
    } else {
      Get.toNovelReadContent(
        fictionId: fictionId,
        chapterIndex: curChapter.value,
      );
    }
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
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    super.onInit();
    fictionId = Utils.asType<int>(Get.arguments['fictionId'])!;
    fetchDetail();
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
}
