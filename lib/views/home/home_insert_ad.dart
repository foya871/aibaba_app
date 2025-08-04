/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-16 19:18:58
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-08 10:28:56
 * @FilePath: /aibaba_app/lib/views/home/home_insert_ad.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:aibaba_app/components/ad/ad_enum.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';

import '../../components/ad/ad_utils.dart';
import '../../components/image_view.dart';
import '../../utils/ad_jump.dart';

class HomeInsertAd extends StatelessWidget {
  final AdApiType adress;
  final double height;
  final double? asp;
  const HomeInsertAd({
    super.key,
    required this.adress,
    required this.height,
    this.asp,
  });

  @override
  Widget build(BuildContext context) {
    final ads = adHelper.getAdLoadInOrder(adress);
    ValueNotifier<int> idx = ValueNotifier(0);
    if (ads.isEmpty) return const SizedBox.shrink();
    return Stack(
      alignment: AlignmentDirectional.center,
      children: [
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.w)),
          clipBehavior: Clip.hardEdge,
          child: CarouselSlider.builder(
            itemCount: ads.length,
            itemBuilder: (context, index, pageViewIndex) {
              return SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: GestureDetector(
                  onTap: () {
                    kAdjump(ads[index]);
                  },
                  child: ImageView(
                    src: ads[index].adImage ?? '',
                    fit: BoxFit.fill,
                  ),
                ),
              );
            },
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              viewportFraction: 1,
              aspectRatio: asp ?? 1,
              onPageChanged: (index, reason) {
                idx.value = index;
              },
            ),
          ),
        ),
      ],
    );
  }
}
