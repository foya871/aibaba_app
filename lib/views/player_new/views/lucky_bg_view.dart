/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:12:34
 * @LastEditTime: 2025-07-08 09:31:20
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/player_new/views/lucky_bg_view.dart
 */

import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/views/player_new/helper/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import '../../../components/image_view.dart';

///福袋业务View
class LuckyBag extends StatelessWidget {
  const LuckyBag({
    super.key,
    required this.mode,
    required this.toReceive,
    required this.toWatch,
  });
  final LucyMode mode;
  final VoidCallback toReceive;
  final VoidCallback toWatch;
  @override
  Widget build(BuildContext context) {
    switch (mode) {
      case LucyMode.toWatch:
        return _buildToWatch();
      case LucyMode.receive:
        return _buildReceive();
      case LucyMode.dismiss:
        return _buildDismiss();
    }
  }

  _buildDismiss() {
    return const SizedBox.shrink();
  }

  _buildReceive() {
    return ImageView(
      fit: BoxFit.contain,
      src: AppImagePath.player_bg_receive_bag,
      height: 28.w,
      width: 99.w,
    ).onTap(toReceive);
  }

  _buildToWatch() {
    return ImageView(
      fit: BoxFit.contain,
      src: AppImagePath.player_bg_to_watch_bag,
      height: 28.w,
      width: 130.w,
    ).onTap(toWatch);
  }
}
