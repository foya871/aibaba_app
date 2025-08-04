import 'package:aibaba_app/components/ad_banner/ad_banner.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/views/portray/portray_child_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

class PortrayChildPage extends StatefulWidget {
  const PortrayChildPage({
    super.key,
    required this.classId,
  });

  final int classId;

  @override
  State createState() => _PortrayChildPageState();
}

class _PortrayChildPageState extends State<PortrayChildPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  _buildTabBar() {
    var selectedColor = COLOR.color_FA67FF;
    var unselectedColor = COLOR.color_8e8e93;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w500,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w400,
    );

    return SizedBox(
      height: 22.w,
      child: TabBar(
        controller: tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        labelPadding: EdgeInsets.only(right: 30.w),
        indicator: const BoxDecoration(),
        indicatorPadding: EdgeInsets.zero,
        overlayColor: MaterialStateProperty.all(COLOR.transparent),
        tabs: const [
          Tab(text: '热门'),
          Tab(text: '最新'),
          Tab(text: '点赞'),
          Tab(text: '随机'),
        ],
      ),
    ).paddingOnly(left: 10.w, top: 10.w);
  }

  _buildTabBarView() {
    return TabBarView(
      controller: tabController,
      children: <Widget>[
        PortrayChildListPage(
          dataType: 1,
          loadType: 1,
          classId: widget.classId,
        ),
        PortrayChildListPage(
          dataType: 2,
          loadType: 2,
          classId: widget.classId,
        ),
        PortrayChildListPage(
          dataType: 3,
          loadType: 3,
          classId: widget.classId,
        ),
        PortrayChildListPage(
          dataType: 4,
          loadType: 4,
          classId: widget.classId,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          color: const Color(0xff2d2d2d),
          child: Column(
            children: [
              AdBanner.index().marginOnly(top: 10.w),
              10.verticalSpaceFromWidth,
            ],
          ),
        ),
        _buildTabBar(),
        Expanded(
          child: _buildTabBarView(),
        ),
      ],
    );
  }
}
