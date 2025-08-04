/*
 * @Author: wdz
 * @Date: 2025-06-04 18:34:07
 * @LastEditTime: 2025-06-18 15:24:35
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/portray/portray_recommend_page.dart
 */
import 'package:aibaba_app/components/ad_banner/ad_banner.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/community/community_page_controller.dart';
import 'package:aibaba_app/views/portray/portray_recommend_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PortrayRecommendPage extends GetView<CommunityPageController> {
  const PortrayRecommendPage({super.key});

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          Container(
            color: const Color(0xff2d2d2d),
            child: Column(
              children: [
                AdBanner.index().marginOnly(top: 10.w),
                10.verticalSpaceFromWidth,
              ],
            ),
          ).sliver,
        ];
      },
      body: const PortrayRecommendListPage(),
    );
  }
}
