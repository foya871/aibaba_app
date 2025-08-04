import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/components/no_more/no_more.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/model/mine/withdraw_record_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'withdraw_record_page_controller.dart';

class WithdrawRecordPage extends GetView<WithdrawRecordPageController> {
  const WithdrawRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: const Text('提现记录')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
        controller: controller.refreshController,
        refreshOnStart: true,
        onRefresh: () async {
          controller.getHttpData(isRefresh: true);
        },
        onLoad: () async {
          controller.getHttpData(isRefresh: false);
        },
        child: PagedListView.separated(
          pagingController: controller.pagingControllers,
          padding: EdgeInsets.all(10.w),
          builderDelegate: PagedChildBuilderDelegate<WithdrawRecordModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, value, index) => _buildItemView(value),
          ),
          separatorBuilder: (context, index) => 15.verticalSpace,
        ));
  }

  _buildItemView(WithdrawRecordModel item) {
    return AppBgView(
      radius: 5.w,
      backgroundColor: COLOR.color_2D2D2D,
      padding: EdgeInsets.all(15.w),
      child: Column(
        children: [
          TextView(
            text: Utils.dateFormat(item.createdAt ?? '', precision: 'minute'),
            fontSize: 10.w,
            color: COLOR.color_8e8e93,
          ),
          5.verticalSpace,
          Row(
            children: [
              TextView(
                text: "提现${item.money ?? 0}元",
                fontSize: 14.w,
                color: COLOR.white,
                fontWeight: FontWeight.w500,
              ),
              const Spacer(),
              TextView(
                text: '实付款:',
                fontSize: 10.w,
                color: COLOR.color_AEAFB5,
              ),
              TextView(
                text: '¥${item.realityMoney ?? 0}',
                fontSize: 12.w,
                color: COLOR.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
