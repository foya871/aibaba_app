/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:12:34
 * @LastEditTime: 2025-07-09 14:12:01
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/player_new/views/vip_permission_new_view.dart
 */

import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../controllers/video_play_new_controller.dart';

///Vip权限View
class VipPermissionNewView extends StatelessWidget {
  final VideoPlayNewController vc;

  const VipPermissionNewView({super.key, required this.vc});

  @override
  Widget build(BuildContext context) {
    if (!vc.showVipPermission) return const SizedBox.shrink();

    return Positioned.fill(
      child: Container(
        color: Colors.black.withValues(alpha: 0.7),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                children: [
                  ImageView(
                    src: AppImagePath.player_icon_back,
                    width: 22.w,
                    height: 22.w,
                  ).onTap(Get.back),
                  const Spacer(),
                  ImageView(
                    src: AppImagePath.player_icon_share_top,
                    height: 22.w,
                    width: 22.w,
                  ).onTap(Get.toShare)
                ],
              ),
            ),
            11.verticalSpace,
            TextView(
                text: "试看已结束",
                fontSize: 15.w,
                color: Colors.white,
                fontWeight: FontWeight.bold),
            vc.isVipVideo ? _buildVip() : _buildCoin()
          ],
        ),
      ),
    );
  }

  _buildVip() {
    return Column(
      children: [
        5.verticalSpace,
        TextView(
            text: '开通会员观看精彩完整版',
            fontSize: 15.w,
            fontWeight: FontWeight.w500,
            color: COLOR.white),
        15.verticalSpace,
        Container(
          alignment: Alignment.center,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(AppImagePath.player_bg_dialog_bottom))),
          height: 40.w,
          width: 163.w,
          child: TextView(
            text: '立即开通VIP',
            fontSize: 15.w,
            fontWeight: FontWeight.w500,
            color: COLOR.white,
          ).onTap(() => showToOpenVipDialog(Get.context!)),
        )
      ],
    );
  }

  _buildCoin() {
    var user = Get.find<UserService>();
    var gold = user.assets.gold ?? 0;
    return Column(
      children: [
        5.verticalSpace,
        RichText(
          text: TextSpan(children: [
            TextSpan(
                text: '${vc.video.value.price}金币 ',
                style: TextStyle(
                    color: COLOR.color_d439fe,
                    fontSize: 15.w,
                    fontWeight: FontWeight.w500)),
            TextSpan(
                text: '解锁观看精彩完整版',
                style: TextStyle(
                    color: COLOR.white,
                    fontSize: 15.w,
                    fontWeight: FontWeight.w500)),
          ]),
        ),
        5.verticalSpace,
        TextView(text: '剩余可用金币：$gold'),
        15.verticalSpace,
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.w),
                  border: Border.all(color: COLOR.color_FFCD75)),
              height: 40.w,
              width: 113.w,
              child: TextView(
                text: '金币充值',
                fontSize: 15.w,
                fontWeight: FontWeight.w500,
                color: COLOR.color_FFCD75,
              ).onTap(Get.toWallet),
            ),
            9.horizontalSpace,
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.w),
                  color: COLOR.color_9E1Db8),
              height: 40.w,
              width: 113.w,
              child: TextView(
                text: '开通会员',
                fontSize: 15.w,
                fontWeight: FontWeight.w500,
                color: COLOR.white,
              ).onTap(Get.toVip),
            ),
          ],
        )
      ],
    );
  }
}
