/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-16 19:18:58
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-08 10:36:03
 * @FilePath: /aibaba_app/lib/components/ad_banner/ad_banner.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:aibaba_app/components/ad/ad_utils.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/utils/ad_jump.dart';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../ad/ad_enum.dart';

class AdBanner extends StatelessWidget {
  final AdApiType adress;
  final double? height;
  final EdgeInsets? margin;
  final bool? showIndicator;
  final double? indicatorSize;
  final double? bottomMargin;
  final Color? selectedColor;
  final Color? normalColor;

  AdBanner(
      {super.key,
      required this.adress,
      this.height,
      this.margin,
      this.showIndicator,
      this.bottomMargin,
      this.selectedColor,
      this.normalColor,
      this.indicatorSize});

  AdBanner.index(
      {super.key,
      this.margin,
      this.bottomMargin,
      this.selectedColor,
      this.normalColor,
      this.indicatorSize})
      : adress = AdApiType.TOP_VERTICAL_BANNER,
        height = 180.w,
        showIndicator = true;

  @override
  Widget build(BuildContext context) {
    final ads = adHelper.getAdLoadInOrder(adress);
    ValueNotifier<int> idx = ValueNotifier(0);
    if (ads.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        Container(
          margin: margin,
          child: CarouselSlider.builder(
            itemCount: ads.length,
            itemBuilder: (context, index, pageViewIndex) {
              return SizedBox(
                width: 105.w,
                height: 160.w,
                child: ImageView(
                  src: ads[index].adImage ?? '',
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(10.w),
                ).onTap(() => kAdjump(ads[index])),
              );
            },
            options: CarouselOptions(
              autoPlay: true,
              height: 160.w,
              enlargeCenterPage: true,
              viewportFraction: 0.3,
              aspectRatio: (160 / 105),
              enlargeFactor: 0.2,
              onPageChanged: (index, reason) {
                idx.value = index;
              },
            ),
          ),
        ),
        if (showIndicator == true) 10.verticalSpaceFromWidth,
        if (showIndicator == true)
          ValueListenableBuilder<int>(
            valueListenable: idx,
            builder: (BuildContext context, int value, Widget? _) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: ads.mapIndexed((index, entry) {
                  return Container(
                    width: 8.w,
                    height: 8.w,
                    margin: EdgeInsets.symmetric(horizontal: 2.5.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: value == index
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.2),
                    ),
                  );
                }).toList(),
              );
            },
          ),
      ],
    );
  }
}
