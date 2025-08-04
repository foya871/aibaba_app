import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/rich_text_view.dart';
import 'package:aibaba_app/model/mine/redeem_vip_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/text_view.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';
import 'exchange_record_page_controller.dart';

class ExchangeRecordPage extends GetView<ExchangeRecordPageController> {
  const ExchangeRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
        title: const Text('兑换记录'),
      ),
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
          pagingController: controller.pagingController,
          padding: EdgeInsets.all(10.w),
          builderDelegate: PagedChildBuilderDelegate<RedeemVipModel>(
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

  _buildItemView(RedeemVipModel item) {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_2D2D2D,
      padding: EdgeInsets.all(15.w),
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            text: Utils.dateFormat(item.usedTime ?? "", precision: 'minute'),
            fontSize: 10.w,
            color: COLOR.white,
          ),
          5.verticalSpace,
          RichTextView(
            text: '恭喜您兑换成功 ${item.cardName ?? ""}',
            specifyTexts: [item.cardName ?? ""],
            style: TextStyle(fontSize: 14.w, color: COLOR.white),
            highlightStyle:
                TextStyle(fontSize: 14.w, color: COLOR.color_d439fe),
          ),
        ],
      ),
    );
  }
}
