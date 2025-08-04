import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/mine/withdraw_record_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class WithdrawRecordPageController extends GetxController {
  EasyRefreshController refreshController = EasyRefreshController();
  int pageIndex = 1;
  final PagingController<int, WithdrawRecordModel> pagingControllers =
      PagingController(firstPageKey: 1);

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
      pagingControllers.refresh();
    }

    Api.getWithdrawRecords(page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        pagingControllers.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage(response);
      }
    });
  }
}
