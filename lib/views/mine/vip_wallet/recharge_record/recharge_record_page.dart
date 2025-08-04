import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/components/no_more/no_more.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/model/mine/record_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'recharge_record_page_controller.dart';

class RechargeRecordPage extends GetView<RechargeRecordPageController> {
  const RechargeRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: Obx(() => Text(controller.title.value))),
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
          builderDelegate: PagedChildBuilderDelegate<RecordModel>(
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

  _buildItemView(RecordModel item) {
    return AppBgView(
      radius: 5.w,
      backgroundColor: COLOR.color_2D2D2D,
      padding: EdgeInsets.all(15.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextView(
                  text: '订单号：${item.tradeNo}',
                  fontSize: 10.w,
                  color: COLOR.color_8e8e93,
                ),
              ),
              TextView(
                text: item.status == 0 ? "成功" : "失败",
                fontSize: 10.w,
                color: item.status == 0 ? COLOR.white : COLOR.color_8e8e93,
              ),
            ],
          ),
          10.verticalSpace,
          Row(
            children: [
              ImageView(
                src: controller.getPayIcon(item),
                width: 35.w,
                height: 35.w,
              ),
              10.horizontalSpace,
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text: item.title ?? "",
                      fontSize: 14.w,
                      color: COLOR.white,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    5.verticalSpace,
                    Row(
                      children: [
                        TextView(
                          text: Utils.dateFormat(item.createdAt ?? '',
                              precision: 'minute'),
                          fontSize: 12.w,
                          color: COLOR.color_8e8e93,
                        ),
                        const Spacer(),
                        TextView(
                          text: '实付款:',
                          fontSize: 10.w,
                          color: COLOR.color_AEAFB5,
                        ),
                        TextView(
                          text: '¥${item.amount}',
                          fontSize: 12.w,
                          color: COLOR.white,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
