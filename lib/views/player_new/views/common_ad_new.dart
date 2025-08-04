/*
 * @Author: wangdazhuang
 * @Date: 2025-02-20 19:13:43
 * @LastEditTime: 2025-07-08 10:17:23
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/player_new/views/common_ad_new.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/utils/ad_jump.dart';
import 'package:aibaba_app/utils/enum.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_info_model.dart';
import '../../../components/ad/ad_utils.dart';

/// 通用广告View
class CommonAdNew extends StatefulWidget {
  const CommonAdNew({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<CommonAdNew> {
  AdInfoModel? ad;

  @override
  void initState() {
    ad = adHelper.getAdInfo(AdApiType.LONG_VIDEO_PLAY_START);
    if (mounted && ad != null) {
      setState(() {});
    }
    super.initState();
  }

  void tapAd() {
    if (ad == null) return;
    jumpExternalAddress(ad!.adJump ?? '', null);
  }

  @override
  Widget build(BuildContext context) {
    if (ad == null) return const SizedBox.shrink();
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.w)),
      clipBehavior: Clip.hardEdge,
      height: 100.w,
      child: ImageView(
        src: ad!.adImage ?? '',
        height: 100.w,
      ),
    ).onTap(tapAd);
  }
}
