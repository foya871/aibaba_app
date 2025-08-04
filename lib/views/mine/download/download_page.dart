import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/app_bar/common_appbar.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../model/video_base_model.dart';
import '../../../utils/color.dart';
import '../../../utils/m3u8_download/m3u8_download_record.dart';
import 'download_page_controller.dart';

class DownloadPage extends GetView<DownloadPageController> {
  const DownloadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: const Text("下载记录")),
      body: Column(
        children: [
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                _buildBodyView(1).keepAlive,
                _buildBodyView(2).keepAlive,
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildTabBar() {
    return Container(
      height: 28.w,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      margin: EdgeInsets.only(top: 10.w),
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs.map((e) => Tab(text: e.$1)).toList(),
        labelStyle: TextStyle(
          color: COLOR.color_d439fe,
          fontSize: 13.w,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 13.w,
          color: COLOR.white,
        ),
        tabAlignment: TabAlignment.center,
        isScrollable: true,
        dividerHeight: 0,
        indicator: EasyFixedIndicator(
          width: 0.w,
          height: 0.w,
          color: COLOR.transparent,
        ),
      ),
    );
  }

  Widget _buildBodyView(int tabIndex) {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(isRefresh: true, tabIndex: tabIndex);
      },
      onLoad: () async {
        controller.getHttpData(isRefresh: false, tabIndex: tabIndex);
      },
      child: _buildGridView(tabIndex),
    );
  }

  _buildGridView(int tabIndex) {
    return PagedGridView(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<M3u8DownloadRecord>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) {
          VideoBaseModel video = VideoBaseModel(
            mark: value.videoMark,
            title: value.title,
            fakeWatchNum: value.watchNum,
            createdAt: value.createdAt.timeZoneName,
          );
          return tabIndex == 1
              ? VideoBaseCell.smallOnlyName(video: video)
              : VideoBaseCell.bigVerticalOnlyName(video: video);
        },
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 5.w,
        crossAxisSpacing: 5.w,
        childAspectRatio: tabIndex == 1 ? VideoBaseCell.smallAsp() : 0.6,
      ),
    );
  }
}
