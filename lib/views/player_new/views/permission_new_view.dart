/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:12:34
 * @LastEditTime: 2025-07-09 14:11:52
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/player_new/views/permission_new_view.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aibaba_app/assets/styles.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/utils/enum.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import '../controllers/video_play_new_controller.dart';

///播放器权限View
class PermissionNewView extends StatelessWidget {
  final VideoPlayNewController vc;

  const PermissionNewView({super.key, required this.vc});

  @override
  Widget build(BuildContext context) {
    final video = vc.video.value;
    if (video.canWatch == true) return const SizedBox.shrink();
    final type = video.reasonType;
    final isPay = type == VideoReasonTypeValueEnum.NeedPay;
    final txt = isPay ? '${video.price ?? 0}金币观看完整版' : '开通VIP';
    return Positioned(
      right: 0,
      bottom: 50.w,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.w),
              bottomLeft: Radius.circular(15.w)),
          color: COLOR.color_d439fe.withValues(alpha: 0.7),
        ),
        height: 30.w,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: TextView(
          text: txt,
          style:
              kTextStyle(Colors.white, fontsize: 14.w, weight: FontWeight.bold),
        ),
      ).onTap(() {
        if (isPay) {
          vc.showBuyVideoPermissionSheet();
        } else {
          vc.showOpenVipSheet();
        }
      }),
    );
  }
}
