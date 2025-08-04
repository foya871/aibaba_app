import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/mine/fans_follower_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class FollowPageController extends GetxController {
  EasyRefreshController refreshController = EasyRefreshController();
  PagingController<int, FansFollowerModel> pagingController =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getHttpData({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      pagingController.refresh();
    }
    Api.getFansFollowers(isFans: false, page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        pagingController.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingController.appendLastPage(response);
      }
    });
  }


}
