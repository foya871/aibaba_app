import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../model/mine/record_model.dart';

class RechargeRecordPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  EasyRefreshController refreshController = EasyRefreshController();
  int tabIndex = 0;
  int pageIndex = 1;
  final PagingController<int, RecordModel> pagingControllers =
      PagingController(firstPageKey: 1);
  var title = ''.obs;

  @override
  void onInit() {
    tabIndex = Get.arguments ?? 0;
    title.value = tabIndex == 0
        ? '余额明细'
        : tabIndex == 2
            ? '开通记录'
            : '充值记录';
    super.onInit();
  }

  getHttpData({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }

    Api.geRechargeRecordList(tranType: tabIndex, page: pageIndex)
        .then((response) {
      if (response.isNotEmpty) {
        pagingControllers.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage(response);
      }
    });
  }


  getPayIcon(RecordModel item){
    String payIcon = AppImagePath.mine_pay_icon_balance;
    switch (item.payType) {
      case 0:
        payIcon = AppImagePath.mine_pay_icon_balance;
        break;
      case 1:
        payIcon = AppImagePath.mine_pay_icon_ali;
        break;
      case 2:
        payIcon = AppImagePath.mine_pay_icon_wechat;
        break;
      case 3:
        payIcon = AppImagePath.mine_pay_icon_ysf;
        break;
      default:
        payIcon = AppImagePath.mine_pay_icon_balance;
    }
    return payIcon;
  }
}
