import 'package:aibaba_app/services/user_service.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../http/api/api.dart';
import '../../../model/community/community_model.dart';
import '../../../model/user/user_info_model.dart';

class UserHomePageController extends GetxController {
  final userService = Get.find<UserService>();

  var userId = 0;
  var isSelf = false.obs;
  Rx<UserInfo> userInfo = UserInfo.fromJson({}).obs;

  EasyRefreshController refreshController = EasyRefreshController();
  PagingController<int, CommunityModel> pagingController =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;

  @override
  void onInit() {
    userId = Get.arguments ?? 0;
    isSelf.value = userService.user.userId == userId;
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getUserInfoData();
    getHttpData(isRefresh: true);
  }

  getUserInfoData() {
    if(userService.user.userId==userId){
      userInfo.value = userService.user;
      isSelf.value = true;
      return;
    }
    Api.getUserInfo(userId: userId).then((response) {
      if (response != null) {
        userInfo.value = response;
        if (userInfo.value.userId == userService.user.userId) {
          isSelf.value = true;
        }
      }
    });
  }

  getHttpData({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      pagingController.refresh();
    }
    Api.getPersonDynamicList(
      userId: userId,
      page: pageIndex,
    ).then((response) {
      if (response.isNotEmpty) {
        pagingController.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingController.appendLastPage(response);
      }
    });
  }
}
