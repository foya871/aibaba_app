/*
 * @Author: wdz
 * @Date: 2025-06-18 21:14:12
 * @LastEditTime: 2025-07-08 09:53:20
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/components/ad_banner/text_ad.dart
 */
import 'package:aibaba_app/components/ad/ad_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aibaba_app/utils/ad_jump.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../ad/ad_utils.dart';

class TextAd extends StatelessWidget {
  const TextAd({
    super.key,
    required this.address,
  });

  const TextAd.index({super.key}) : address = AdApiType.TEXT;
  final AdApiType address;

  String initColor(int idx) {
    if (idx % 5 == 0) {
      return '#f5114c';
    }
    if (idx % 2 == 1) {
      return '#088aff';
    }
    return '#00cb03';
  }

  @override
  Widget build(BuildContext context) {
    final ads = adHelper.getAdLoadInOrder(address);
    if (ads.isEmpty) return const SizedBox.shrink();
    double screenWidth = MediaQuery.of(context).size.width; // 获取屏幕宽度
    double padding = 16.w * 2; // 假设有左右 16.w padding
    double spacing = 6.w; // Wrap 的 spacing
    // int itemCount = ads.length;
    // int columnCount = itemCount > 3 ? 3 : itemCount; // 限制最多 3 列
    int columnCount = 3;
    double maxWidth =
        (screenWidth - padding - (spacing * (columnCount - 1))) / columnCount;

    return Wrap(
      spacing: spacing,
      runSpacing: 10.w,
      alignment: WrapAlignment.start,
      children: ads.asMap().entries.map((v) {
        return Container(
          height: 38,
          width: 83.w,
          decoration: BoxDecoration(
              color: Color(0xff2d2d2d),
              borderRadius: BorderRadius.all(Radius.circular(4.w))),
          alignment: Alignment.center,
          child: Text(
            '${v.value.adName}',
            style: TextStyle(
              color: Color(0xffcea3ff),
              fontSize: 13.w,
            ),
          ),
        ).onOpaqueTap(() {
          kAdjump(v.value);
        });
      }).toList(),
    );
  }
}
