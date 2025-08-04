import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/app_bar/common_appbar.dart';
import '../../../components/comics_cell.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/novel_cell.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../utils/color.dart';
import '../../community/list/community_cell.dart';
import '../../game/game_cell.dart';
import '../../portray/portray_cell.dart';
import 'like_page_controller.dart';

class LikePage extends GetView<LikePageController> {
  const LikePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: const Text("我的喜欢")),
      body: Column(
        children: [
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                _buildBodyView(1).keepAlive,
                _buildBodyView(2).keepAlive,
                _buildBodyView(3).keepAlive,
                _buildBodyView(4).keepAlive,
                _buildBodyView(5).keepAlive,
                _buildBodyView(6).keepAlive,
                _buildBodyView(7).keepAlive,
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
      child:
          tabIndex == 3 ? _buildListView(tabIndex) : _buildGridView(tabIndex),
    );
  }

  _buildListView(int tabIndex) {
    return PagedListView.separated(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: EdgeInsets.symmetric(vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) => CommunityCell(model: value),
      ),
      separatorBuilder: (context, index) => 10.verticalSpace,
    );
  }

  _buildGridView(int tabIndex) {
    return PagedGridView(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) {
            if (tabIndex == 1) {
              return VideoBaseCell.small(video: value);
            }
            if (tabIndex == 2) {
              return VideoBaseCell.bigVertical(video: value);
            }
            if (tabIndex == 4) {
              return GameCell(game: value);
            }
            if (tabIndex == 5) {
              return ComicsCell(comics: value, isPrevent: false);
            }
            if (tabIndex == 6) {
              return PortrayCell(portray: value);
            }
            if (tabIndex == 7) {
              return NovelCell(novel: value);
            }
            return const SizedBox.shrink();
          }),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: tabIndex == 5 || tabIndex == 6 || tabIndex == 7 ? 3 : 2,
        mainAxisSpacing: 5.w,
        crossAxisSpacing: 5.w,
        childAspectRatio: tabIndex == 1
            ? VideoBaseCell.smallAsp()
            : tabIndex == 2
                ? 0.64
                : tabIndex == 4
                    ? 1.34
                    : 0.6,
      ),
    );
  }
}
