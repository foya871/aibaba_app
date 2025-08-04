import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/short_widget/video_base_collection_cell.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/game/game_cell.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';
import 'search_result_page_controller.dart';

import '../../../components/comics_cell.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/novel_cell.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../community/list/community_cell.dart';
import '../../portray/portray_cell.dart';

class SearchResultPage extends GetView<SearchResultPageController> {
  const SearchResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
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

  AppBar _buildAppBar() {
    return CommonAppbar(
      titleSpacing: 0,
      title: GestureDetector(
        onTap: Get.back,
        child: Container(
          decoration: BoxDecoration(
            color: COLOR.color_3B3B3B.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(16.w),
          ),
          height: 32.w,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            children: [
              ImageView(
                src: AppImagePath.app_default_search,
                width: 15.w,
              ),
              Expanded(
                child: SizedBox(
                  height: 30.w,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: TextView(
                        text: controller.keyWord,
                        fontSize: 14.w,
                        color: COLOR.white,
                      ),
                    ),
                  ),
                ),
              ),
              10.horizontalSpace,
            ],
          ),
        ),
      ),
    );
  }

  _buildTabBar() {
    final style = TextStyle(fontSize: 15.w);
    return Container(
      alignment: Alignment.centerLeft,
      height: 36.w,
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs.map((e) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w), // 减小左右间距
            child: Tab(text: e.$1),
          );
        }).toList(),
        isScrollable: true,
        indicatorColor: Colors.transparent,
        tabAlignment: TabAlignment.center,
        labelColor: COLOR.themeSelectedColor,
        labelStyle: style.copyWith(fontWeight: FontWeight.bold),
        // 可选：增强选中标签可读性
        unselectedLabelStyle: style,
        unselectedLabelColor: COLOR.white.withValues(alpha: 0.5),
        dividerHeight: 0,
        labelPadding: EdgeInsets.zero, // 移除默认的额外边距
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
          tabIndex == 4 ? _buildListView(tabIndex) : _buildGridView(tabIndex),
    );
  }

  _buildListView(int tabIndex) {
    return PagedListView.separated(
      pagingController: controller.pagingControllers[tabIndex]!,
      // padding: EdgeInsets.symmetric(vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) => CommunityCell(model: value),
      ),
      separatorBuilder: (context, index) => 0.verticalSpaceFromWidth,
    );
  }

  _buildGridView(int tabIndex) {
    int crossAxisCount;
    double childAspectRatio = VideoBaseCell.smallAsp();
    if (tabIndex == 3 || tabIndex == 4) {
      crossAxisCount = 1;
      childAspectRatio = 355 / 244;
    } else if (tabIndex == 6) {
      crossAxisCount = 3;
      childAspectRatio = 0.61;
    } else if (tabIndex == 7) {
      crossAxisCount = 3;
      childAspectRatio = 0.62;
    } else if (tabIndex == 2) {
      crossAxisCount = 2;
      childAspectRatio = 0.65;
    } else {
      crossAxisCount = 2;
      childAspectRatio = 174 / 125;
    }
    return PagedGridView(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) {
          if (tabIndex == 1) {
            //视频
            return VideoBaseCell.smallOnlyName(video: value);
          }
          if (tabIndex == 2) {
            //抖音
            return VideoBaseCell.bigVertical(
              video: value,
              onTap: () => Get.toShortVideoPlay(
                controller.list2,
                initId: controller.list2[index].videoId ?? 0,
              ),
            );
          }
          if (tabIndex == 3) {
            //合集
            return VideoBaseCollectionCell.bigVertical(video: value);
          }
          if (tabIndex == 4) {
            //贴子
            return ComicsCell(comics: value, isPrevent: true);
          }
          if (tabIndex == 5) {
            //游戏
            return GameCell(
              game: value,
            );
          }
          if (tabIndex == 6) {
            //写真
            return PortrayCell(portray: value);
          }
          if (tabIndex == 7) {
            //小说
            return NovelCell(novel: value);
          }
          return const SizedBox.shrink();
        },
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 10.w,
        crossAxisSpacing: 5.w,
        childAspectRatio: childAspectRatio,
      ),
    );
  }
}
