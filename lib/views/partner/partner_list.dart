/*
 * @Author: wdz
 * @Date: 2025-05-28 21:07:30
 * @LastEditTime: 2025-06-18 16:16:35
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/partner/partner_list.dart
 */
import 'package:aibaba_app/components/ad/ad_info_model.dart';
import 'package:aibaba_app/components/ad_banner/ad_banner.dart';
import 'package:aibaba_app/components/base_page/base_loading_widget.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/utils/ad_jump.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/partner/partner_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../components/text_view.dart';

class PartnerList extends StatelessWidget {
  final AdStations station;

  const PartnerList({super.key, required this.station});
  PartnerListController get controller =>
      Get.find<PartnerListController>(tag: '${station.stationId}');

  Widget _buildItem(AdInfoModel item, double itemW) {
    return SizedBox(
      width: itemW,
      child: Column(
        children: [
          ImageView(
            src: item.adImage ?? '',
            width: itemW,
            height: itemW,
            borderRadius: BorderRadius.circular(5.w),
          ),
          5.verticalSpaceFromWidth,
          SizedBox(
            width: itemW,
            child: TextView(
                text: item.name ?? '', maxLines: 1, color: Colors.white),
          )
        ],
      ),
    ).onTap(() {
      kAdInfoJump(item);
    });
  }

  PagedGridView _buildListView() {
    final gap = 10.w;
    final itemW = (Get.width - 24.w - gap * 4) / 5.0;
    final itemH = itemW + 5.w + 20.w;

    return PagedGridView<int, AdInfoModel>(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.w),
      addAutomaticKeepAlives: true,
      pagingController: controller.pageController,
      builderDelegate: PagedChildBuilderDelegate(
        itemBuilder: (context, item, index) => _buildItem(item, itemW),
        noMoreItemsIndicatorBuilder: (_) => const SizedBox.shrink(),
        noItemsFoundIndicatorBuilder: (_) => const NoData(),
        firstPageProgressIndicatorBuilder: (context) =>
            const BaseLoadingWidget(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        mainAxisSpacing: 10.w,
        crossAxisSpacing: 10.w,
        childAspectRatio: itemW / itemH,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return controller.obx(
      (_) => NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            Container(
              color: const Color(0xff2d2d2d),
              child: Column(
                children: [
                  AdBanner.index(),
                  10.verticalSpaceFromWidth,
                ],
              ),
            ).sliverBox,
          ];
        },
        body: RefreshIndicator(
            onRefresh: () =>
                Future.sync(() => controller.pageController.refresh()),
            child: _buildListView()),
      ),
      onLoading: const BaseLoadingWidget(),
      onEmpty: const NoData(),
      onError: (e) => const NoData(),
    );
  }
}
