import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:aibaba_app/components/comics_cell.dart';
import 'package:aibaba_app/components/novel_cell.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/model/novel/novel_list.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/comics/comics_page_tab_controller.dart';
import 'package:aibaba_app/views/novel/novel_page_tab_controller.dart';

import '../../../model/comics/comics_book.dart';
import '../../components/no_more/no_data.dart';
import '../../components/no_more/no_more.dart';
import '../../utils/color.dart';
import 'novel_page_controller.dart';

class NovelTabPage extends StatefulWidget {
  final String comicsTag;

  const NovelTabPage({Key? key, required this.comicsTag}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return ComicsTabPageState();
  }
}

class ComicsTabPageState extends State<NovelTabPage> {
  String get comicsTag => widget.comicsTag;

  NovelTabPageController get controller =>
      Get.find<NovelTabPageController>(tag: comicsTag);

  bool get _isAudio => widget.comicsTag == '有声小说';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildContentView(1).keepAlive,
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        // _buildTabBar(),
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
        indicator: UnderlineTabIndicator(
            borderSide: BorderSide(width: 2.w, color: Colors.blue),
            insets: EdgeInsets.symmetric(horizontal: 50.0)),
        isScrollable: true,
        tabAlignment: TabAlignment.center,
        labelColor: Colors.white,
        labelStyle: style,
        unselectedLabelColor: COLOR.color_8e8e93,
        unselectedLabelStyle: style,
        indicatorPadding: EdgeInsets.symmetric(vertical: 7.w),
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
          childAspectRatio: 0.58,
        ),
        builderDelegate: PagedChildBuilderDelegate<NovelList>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => NovelCell(novel: value),
        ),
      ),
    );
  }
}
