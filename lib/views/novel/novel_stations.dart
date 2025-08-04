import 'package:aibaba_app/components/comics_cell.dart';
import 'package:aibaba_app/components/novel_cell.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/comics/comic_catagory.dart';
import 'package:aibaba_app/model/comics/comics_book.dart';
import 'package:aibaba_app/model/comics/comics_classify.dart';
import 'package:aibaba_app/model/game/game_type_model.dart';
import 'package:aibaba_app/model/novel/novel_list.dart';
import 'package:aibaba_app/model/novel/novel_station.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/comics/commic_station_controller.dart';
import 'package:aibaba_app/views/novel/novel_station_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../components/ad_banner/ad_banner.dart';
import '../../model/comics/novel_category.dart';

class NovelStations extends StatelessWidget {
  final NovelCategory classify;

  late NovelStationController controller;

  NovelStations(this.classify, {Key? key}) : super(key: key) {
    controller = Get.put(NovelStationController(category: classify));
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.categoryStation.value.isEmpty
        ? const SizedBox.shrink()
        : CustomScrollView(controller: ScrollController(), slivers: [
            Container(
              color: const Color(0xff2d2d2d),
              child: Column(
                children: [
                  AdBanner.index(),
                  10.verticalSpaceFromWidth,
                ],
              ),
            ).sliver,
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (BuildContext context, int index) {
                  return _buildChannel(
                      controller.categoryStation.value[index],
                      controller.novelCategoryByClassMarkMap[controller
                          .categoryStation.value[index].stationName!]!);
                },
                childCount: controller.categoryStation.value.length,
              ),
            ),
          ]));
    // Column(
    //   children: [
    //     // 广告
    //     Container(
    //       width:double.infinity,
    //       height: 160.w,
    //     ),
    //     Expanded(
    //       child: ListView.builder(
    //         itemCount: controller.categoryStation.value.length,
    //         itemBuilder: (context, index) {
    //           return _buildChannel(controller.categoryStation.value[index].categoryName!,
    //               controller.comicCategoryByClassMarkMap[controller.categoryStation.value[index].categoryName!]!);
    //         },
    //       ),
    //     ),
    //   ],
    // ));
  }

  Widget _buildChannel(NovelStation category, List<NovelList> items) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RSizedBox.vertical(10.w),
          Row(
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 0.w),
                  child: Image.asset(
                    AppImagePath.portray_channel_icon,
                    width: 15.w,
                    height: 15.w,
                  )),
              Text(
                category.stationName ?? "",
                style: TextStyle(fontSize: 16.w, fontWeight: FontWeight.bold),
              ).marginOnly(left: 5.w),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(right: 0.w),
                child: Row(
                  children: [
                    Text(
                      "更多",
                      style: TextStyle(fontSize: 12.w, color: Colors.grey),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 12.w,
                      color: Colors.grey,
                    )
                  ],
                ).onTap(() {
                  Get.toNovelMore(category);
                }),
              )
            ],
          ),
          RSizedBox.vertical(7.w),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 10.w,
              childAspectRatio: 0.60,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return NovelCell(
                novel: items[index],
              );
            },
          ),
        ],
      ),
    );
  }
}
