import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:aibaba_app/components/comics_cell.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/comics/comics_page_tab_controller.dart';

import '../../../model/comics/comics_book.dart';
import '../../components/no_more/no_data.dart';
import '../../components/no_more/no_more.dart';
import '../../utils/color.dart';
import 'comics_page_controller.dart';

class ComicsTabPage extends StatefulWidget {
  final String comicsTag;

  const ComicsTabPage({Key? key, required this.comicsTag}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return ComicsTabPageState();
  }
}

class ComicsTabPageState extends State<ComicsTabPage> {
  String get comicsTag => widget.comicsTag;

  ComicsTabPageController get controller =>
      Get.find<ComicsTabPageController>(tag: comicsTag);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        _buildTabBar(),
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: [
              _buildContentView(1).keepAlive,
              _buildContentView(2).keepAlive,
              _buildContentView(3).keepAlive,
            ],
          ),
        ),
      ],
    );
    ;
  }

  _buildTabBar() {
    final style = TextStyle(fontSize: 12.w);
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs.map((station) {
          return Tab(text: station.item1).paddingHorizontal(10.w);
        }).toList(),
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelColor: Colors.white,
        labelStyle: style,
        indicator: UnderlineTabIndicator(
            borderSide: BorderSide(width: 2.w, color: Colors.blue),
            insets: EdgeInsets.symmetric(horizontal: 50.0)),
        unselectedLabelColor: COLOR.color_8e8e93,
        unselectedLabelStyle: style,
        dividerHeight: 0,
        indicatorPadding: EdgeInsets.symmetric(vertical: 7.w),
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
          childAspectRatio: 0.58,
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
            isPrevent: false,
          ),
        ),
      ),
    );
  }
}
