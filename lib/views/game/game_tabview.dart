import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/views/comics/commic_stations.dart';
import 'package:aibaba_app/views/comics/commic_tab_view_controller.dart';
import 'package:aibaba_app/views/game/game_stations.dart';
import 'package:aibaba_app/views/game/game_tab_view_controller.dart';
import 'package:aibaba_app/views/novel/novel_stations.dart';
import 'package:aibaba_app/views/novel/novel_tab_view_controller.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'game_tab_class.dart';

class GameCommunityPage extends StatelessWidget {
  late GameHomePageController controller;

  GameCommunityPage({Key? key}) : super(key: key) {
    controller = Get.put(GameHomePageController());
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.categories.isEmpty
        ? const SizedBox.shrink()
        : Column(
            children: [
              _buildTabBar(),
              Expanded(
                child: _buildTabBarView(),
              )
            ],
          ));
  }

  _buildTabBar() {
    var selectedColor = COLOR.white;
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

    return Container(
      height: 28.w,
      color: const Color(0xff2d2d2d),
      child: TabBar(
        controller: controller.tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        labelPadding: EdgeInsets.symmetric(horizontal: 10.w),
        indicator: EasyFixedIndicator(
          color: COLOR.color_d439fe,
          width: 10.w,
          height: 3.w,
          borderRadius: BorderRadius.circular(3.w),
        ),
        indicatorPadding: EdgeInsets.zero,
        overlayColor: MaterialStateProperty.all(COLOR.transparent),
        tabs: controller.categories.asMap().entries.map((e) {
          var model = e.value;
          return Tab(
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(model.gameCollectionName ?? ''),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTabBarView() {
    return Obx(() {
      if (controller.categories.value.isEmpty) return NoData();
      return TabBarView(
        controller: controller.tabController,
        children: controller.categories.value.map((e) {
          // 判断 tabIndex 是否为 1（热门推荐）
          if (e.gameCollectionName == "热门推荐") {
            return GameStations(e); // 热门推荐使用 CommicStations
          } else {
            return GameTabClassPage(comicsTag: e); // 其他情况使用 ComicsTabClassPage
          }
        }).toList(),
      );
    });
  }
}

// class ComicCell extends StatelessWidget {
//   final ComicItem item;
//
//   ComicCell({required this.item});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8.w),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             spreadRadius: 2,
//             blurRadius: 5,
//             offset: Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Expanded(
//             child: ImageView(
//               src: item.imageUrl,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.all(8.w),
//             child: Text(
//               item.title,
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(fontSize: 14.w),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
