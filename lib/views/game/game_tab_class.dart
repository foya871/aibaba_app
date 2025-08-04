import 'package:aibaba_app/components/ad_banner/ad_banner.dart';
import 'package:aibaba_app/components/comics_cell.dart';
import 'package:aibaba_app/components/novel_cell.dart';
import 'package:aibaba_app/model/comics/comic_catagory.dart';
import 'package:aibaba_app/model/comics/comics_classify.dart';
import 'package:aibaba_app/model/comics/novel_category.dart';
import 'package:aibaba_app/model/game/game_cell_model.dart';
import 'package:aibaba_app/model/game/game_type_model.dart';
import 'package:aibaba_app/model/novel/novel_list.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/comics/comics_tab_page.dart';
import 'package:aibaba_app/views/comics/commic_tab_class_controller.dart';
import 'package:aibaba_app/views/game/game_cell.dart';
import 'package:aibaba_app/views/game/game_tab_class_controller.dart';
import 'package:aibaba_app/views/novel/novel_tab_class_controller.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../model/comics/comics_book.dart';
import '../../components/no_more/no_data.dart';
import '../../components/no_more/no_more.dart';
import '../../utils/color.dart';

class GameTabClassPage extends StatefulWidget {
  final GameTypeModel comicsTag;

  GameTabClassPage({Key? key, required this.comicsTag}) : super(key: key) {
    Get.put(GameTabClassController(category: comicsTag),
        tag: comicsTag.gameCollectionName);
  }

  @override
  State<StatefulWidget> createState() {
    return NovelTabPageState(comicsTag);
  }
}

class NovelTabPageState extends State<GameTabClassPage> {
  late GameTabClassController controller;
  NovelTabPageState(GameTypeModel classify) {
    controller = Get.find(tag: classify.gameCollectionName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBodyViewWithListview(),
    );
  }

  _buildBodyViewWithListview() {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          Container(
              color: const Color(0xff2d2d2d),
              child: Column(
                children: [
                  AdBanner.index(),
                  10.verticalSpaceFromWidth,
                ],
              )).sliver,
          SliverToBoxAdapter(
            child: _buildTabBar(),
          ),
        ];
      },
      body: TabBarView(
        controller: controller.tabController,
        children: [
          _buildContentView(1).keepAlive,
          _buildContentView(2).keepAlive,
          _buildContentView(3).keepAlive,
          _buildContentView(4).keepAlive,
        ],
      ),
    );
  }

  _buildBodyViewWithScrollview() {
    return CustomScrollView(
      slivers: [
        AdBanner.index().sliver,
        // tabView 内容
        SliverFillRemaining(
          child: DefaultTabController(
            length: 4,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTabBar(),
                Expanded(
                  child: TabBarView(
                    controller: controller.tabController,
                    children: [
                      _buildContentView(1).keepAlive,
                      _buildContentView(2).keepAlive,
                      _buildContentView(3).keepAlive,
                      _buildContentView(4).keepAlive,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Container(
          color: const Color(0xff2d2d2d),
          child: Column(
            children: [
              10.verticalSpaceFromWidth,
              AdBanner.index(),
              10.verticalSpaceFromWidth,
            ],
          ),
        ),
        _buildTabBar(),
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: [
              _buildContentView(1).keepAlive,
              _buildContentView(2).keepAlive,
              _buildContentView(3).keepAlive,
              _buildContentView(4).keepAlive,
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
        tabs: controller.tabs.map((station) {
          return Tab(text: station.item1).paddingHorizontal(10.w);
        }).toList(),
        isScrollable: true,
        dividerColor: Colors.transparent,
        tabAlignment: TabAlignment.start,
        indicatorColor: COLOR.themeSelectedColor,
        labelColor: COLOR.white,
        indicatorPadding: EdgeInsets.only(bottom: 5.w),
        unselectedLabelColor: COLOR.white.withValues(alpha: 0.5),
        labelStyle: TextStyle(fontSize: 15.w),
        unselectedLabelStyle: TextStyle(fontSize: 15.w),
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
          crossAxisCount: 2,
          mainAxisSpacing: 10.w,
          crossAxisSpacing: 7.w,
          childAspectRatio: 174 / 123,
        ),
        builderDelegate: PagedChildBuilderDelegate<GameCellModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => GameCell(game: value),
        ),
      ),
    );
  }
}
