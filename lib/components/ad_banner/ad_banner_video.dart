/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-16 19:18:58
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-08 09:37:53
 * @FilePath: /aibaba_app/lib/components/ad_banner/ad_banner_video.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:aibaba_app/components/ad/ad_enum.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/utils/ad_jump.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../ad/ad_utils.dart';

class AdVideoBanner extends StatelessWidget {
  final AdApiType adress;
  final double? height;
  final EdgeInsets? margin;
  final bool? showIndicator;
  final double? indicatorSize;
  final double? bottomMargin;
  final Color? selectedColor;
  final Color? normalColor;

  AdVideoBanner(
      {super.key,
      required this.adress,
      this.height,
      this.margin,
      this.showIndicator,
      this.bottomMargin,
      this.selectedColor,
      this.normalColor,
      this.indicatorSize});

  @override
  Widget build(BuildContext context) {
    final ads = adHelper.getAdLoadInOrder(adress);
    ValueNotifier<int> idx = ValueNotifier(0);
    if (ads.isEmpty) return const SizedBox.shrink();
    return Stack(
      children: [
        Container(
          margin: margin,
          child: CarouselSlider.builder(
            itemCount: ads.length,
            itemBuilder: (context, index, pageViewIndex) {
              return SizedBox(
                width: 355.w,
                height: 100.w,
                child: ImageView(
                  src: ads[index].adImage ?? '',
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(5.w),
                ).onTap(() => kAdjump(ads[index])),
              );
            },
            options: CarouselOptions(
              autoPlay: true,
              height: 100.w,
              enlargeCenterPage: false,
              viewportFraction: 1,
              aspectRatio: (355 / 105),
              enlargeFactor: 0.2,
              onPageChanged: (index, reason) {
                idx.value = index;
              },
            ),
          ),
        ),
        Positioned(
          bottom: 5.w,
          left: 0.w,
          right: 0.w,
          child: ValueListenableBuilder<int>(
            valueListenable: idx,
            builder: (BuildContext context, int value, Widget? _) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: ads.mapIndexed((index, entry) {
                  return Container(
                    width: 4.w,
                    height: 4.w,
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
        ),
      ],
    );
  }
}
