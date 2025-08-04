import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:aibaba_app/components/comics_cell.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/comics/comics_tab_page.dart';

import '../../../model/comics/comics_book.dart';
import '../../components/no_more/no_data.dart';
import '../../components/no_more/no_more.dart';
import '../../utils/color.dart';
import 'comics_page_controller.dart';

class ComicsPage extends GetView<ComicsPageController> {
  const ComicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: Text(controller.category.categoryName ?? "")),
      body: _buildContentView(1).keepAlive,
    );
  }

  _buildTabBar() {
    final style = TextStyle(fontSize: 12.w);
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs
            .map((e) => Tab(text: e.item1).paddingHorizontal(10.w))
            .toList(),
        isScrollable: true,
        indicatorColor: Colors.white,
        tabAlignment: TabAlignment.center,
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        labelStyle: style,
        unselectedLabelColor: COLOR.color_8e8e93,
        unselectedLabelStyle: style,
        indicator: BoxDecoration(
            color: COLOR.themeSelectedColor,
            borderRadius: BorderRadius.circular(25.w)),
        indicatorPadding: EdgeInsets.symmetric(vertical: 7.w),
        // labelPadding: EdgeInsets.symmetric(horizontal: 20.w),
        dividerHeight: 0,
      ),
    );
  }

  Widget _buildContentView(int tabIndex) {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(tabIndex: tabIndex, isRefresh: true);
      },
      onLoad: () async {
        controller.getHttpData(tabIndex: tabIndex, isRefresh: false);
      },
      child: PagedGridView(
        pagingController: controller.pagingControllers[tabIndex]!,
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 10.w,
          crossAxisSpacing: 10.w,
          childAspectRatio: 0.6,
        ),
        builderDelegate: PagedChildBuilderDelegate<ComicsBookModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => ComicsCell(
            comics: value,
            isShowUpdate: true,
            isPrevent: true,
          ),
        ),
      ),
    );
  }
}
