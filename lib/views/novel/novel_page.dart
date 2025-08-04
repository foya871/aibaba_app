import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/views/novel/novel_page_tab_controller.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:aibaba_app/components/comics_cell.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/comics/comics_tab_page.dart';
import 'package:aibaba_app/views/novel/novel_tab_page.dart';

import '../../../model/comics/comics_book.dart';
import '../../components/no_more/no_data.dart';
import '../../components/no_more/no_more.dart';
import '../../utils/color.dart';
import 'novel_page_controller.dart';

class NovelPage extends GetView<NovelPageController> {
  const NovelPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(NovelTabPageController(controller.novelStation),
        tag: controller.novelStation.stationName);
    return Scaffold(
        appBar: CommonAppbar(
            title: Text(controller.novelStation.stationName ?? "")),
        body: NovelTabPage(comicsTag: controller.novelStation.stationName ?? "")
            .keepAlive);
  }

  _buildTabBar() {
    final style = TextStyle(fontSize: 12.w);
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: TabBar(
        controller: controller.tabController,
        tabs: [
          Tab(text: '有声小说').paddingHorizontal(10.w),
          Tab(text: '文字小说').paddingHorizontal(10.w),
        ],
        dividerColor: Colors.transparent,
        isScrollable: true,
        indicator: UnderlineTabIndicator(
            borderSide: BorderSide(width: 2.w, color: Colors.blue),
            insets: EdgeInsets.symmetric(horizontal: 50.0)),
        tabAlignment: TabAlignment.start,
        indicatorColor: COLOR.color_63d2ff,
        indicatorSize: TabBarIndicatorSize.label,
        labelColor: Colors.white,
        labelStyle: style,
        unselectedLabelColor: COLOR.color_8e8e93,
        unselectedLabelStyle: style,
        indicatorPadding: EdgeInsets.symmetric(vertical: 7.w),
        dividerHeight: 0,
      ),
    );
  }
}
