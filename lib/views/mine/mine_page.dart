import 'package:aibaba_app/components/ad/ad_enum.dart';
import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/utils/ad_jump.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../components/ad_banner/insert_ad.dart';
import 'mine_page_controller.dart';

class MinePage extends GetView<MinePageController> {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Column(
          children: [
            _buildAppBarView(),
            _buildUserInfoView(),
            15.verticalSpace,

            ///购买记录、我的喜欢、观看记录、下载记录
            _buildTopOptionsView(),
            10.verticalSpace,

            ///VIP、金币充值
            _buildVipRechargeView(),
            5.verticalSpace,
            ImageView(
              src: AppImagePath.mine_click_share_bg,
              height: 75.w,
              fit: BoxFit.fill,
            ).onOpaqueTap(() => controller.onClick("分享")),

            ///桌面图标
            if (!kIsWeb) _buildDesktopIconView(),
            if (!kIsWeb) 10.verticalSpace,

            InsertAd(adress: AdApiType.INSERT_IMAGE),
            10.verticalSpace,

            ///个人中心、我的关注、领取兑换、我的作品、在线客服、商务合作
            _buildBottomOptionsView(),
            15.verticalSpace,
          ],
        ),
      ),
    );
  }

  /// AppBar
  _buildAppBarView() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: COLOR.transparent,
      shadowColor: COLOR.transparent,
      actions: [
        Obx(() => AppBgView(
              height: 32.w,
              radius: 16.w,
              backgroundColor: COLOR.color_444444,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              text: controller.isHaveAccount.value ? "切换登录" : "登录",
              textColor: COLOR.white,
              textSize: 14.w,
              onTap: () => controller.isHaveAccount.value
                  ? controller.onClick("切换登录")
                  : controller.onClick("登录"),
            )),
      ],
    );
  }

  /// 用户信息
  _buildUserInfoView() {
    return Row(
      children: [
        Obx(() => ImageView(
              src: "${controller.userService.user.logo}",
              width: 65.w,
              height: 65.w,
              borderRadius: BorderRadius.circular(33.w),
              defaultPlace: AppImagePath.app_default_avatar,
            )),
        10.horizontalSpace,
        Expanded(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Obx(() => TextView(
                      text: controller.userService.user.nickName ?? '游客0000',
                      fontSize: 20.w,
                      color: COLOR.white,
                      fontWeight: FontWeight.w600,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    )),
                // 5.horizontalSpace,
                // Obx(() => AppUtils.getVipTypeToImagePath(
                //     controller.userService.user.vipType ?? 0)
                //     .isEmpty
                //     ? const SizedBox.shrink()
                //     : ImageView(
                //   src: AppUtils.getVipTypeToImagePath(
                //       controller.userService.user.vipType ?? 0),
                //   height: 16.w,
                //   borderRadius: BorderRadius.circular(33.w),
                //   defaultPlace: AppImagePath.app_default_avatar,
                // )),
              ],
            ),
            5.verticalSpace,
            Obx(() => TextView(
                  text: "ID:${controller.userService.user.userId}",
                  fontSize: 12.w,
                  color: COLOR.white,
                )),
          ],
        )),
      ],
    ).onOpaqueTap(() => controller.onClick("编辑资料"));
  }

  /// 购买记录、我的喜欢、观看记录、下载记录
  _buildTopOptionsView() {
    return AppBgView(
      backgroundColor: COLOR.color_2D2D2D,
      radius: 10.w,
      alignment: Alignment.center,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: controller.list1.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          childAspectRatio: 1.3,
        ),
        itemBuilder: (context, index) {
          final item = controller.list1[index];
          return _buildOptionsItemView(item.$1, 20.w, item.$2, 12.w);
        },
      ),
    );
  }

  /// VIP、金币充值
  _buildVipRechargeView() {
    return Row(
      children: [
        Expanded(
          child: Obx(() => _buildVipRechargeItemView(
              AppImagePath.mine_click_vip_bg,
              "VIP会员",
              controller.userService.isVIP
                  ? Utils.dateFormat(
                      controller.userService.user.expiredVip ?? "",
                      precision: 'day')
                  : '您还未开通会员',
              controller.userService.isVIP ? "续费" : "开通")),
        ),
        10.horizontalSpace,
        Expanded(
          child: Obx(() => _buildVipRechargeItemView(
              AppImagePath.mine_click_recharge_bg,
              "金币充值",
              "余额：${controller.userService.assets.gold ?? 0}",
              "充值")),
        ),
      ],
    );
  }

  _buildVipRechargeItemView(
      String bgImage, String title, String desc, String buttonText) {
    return AppBgView(
      height: 70.w,
      imagePath: bgImage,
      fit: BoxFit.fill,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      onTap: () => controller.onClick(title),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              const Spacer(),
              AppBgView(
                height: 24.w,
                radius: 15.w,
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                border: Border.all(color: COLOR.black, width: 0.5.w),
                text: buttonText,
                textColor: COLOR.black,
                textSize: 12.w,
                onTap: () => controller.onClick(title),
              )
            ],
          ),
          5.verticalSpace,
          Row(
            children: [
              TextView(
                text: desc,
                fontSize: 14.w,
                color: COLOR.color_111316,
              ),
              const Spacer(),
            ],
          ),
        ],
      ),
    );
  }

  ///桌面图标
  _buildDesktopIconView() {
    return AppBgView(
      backgroundColor: COLOR.color_2D2D2D,
      radius: 10.w,
      alignment: Alignment.center,
      padding: EdgeInsets.all(10.w),
      child: Column(
        children: [
          Row(
            children: [
              ImageView(
                src: AppImagePath.mine_icon_desktop,
                width: 15.w,
                height: 15.w,
              ),
              5.horizontalSpace,
              TextView(
                text: "桌面图标",
                fontSize: 15.w,
                color: COLOR.white,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          8.verticalSpace,
          Wrap(
            spacing: 5.w,
            children: controller.desktops.map((item) {
              return Column(
                children: [
                  ImageView(src: item.$1, width: 42.w, height: 42.w),
                  5.verticalSpace,
                  TextView(
                    text: item.$2,
                    fontSize: 13.w,
                    color: COLOR.color_8e8e93,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ).onOpaqueTap(() => controller.onClickDesktopIcon(item));
            }).toList(),
          ),
        ],
      ),
    );
  }

  /// 个人中心、我的关注、领取兑换、我的作品、在线客服、商务合作
  _buildBottomOptionsView() {
    return AppBgView(
      backgroundColor: COLOR.color_2D2D2D,
      radius: 10.w,
      alignment: Alignment.center,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: controller.list2.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          childAspectRatio: 1.2,
        ),
        itemBuilder: (context, index) {
          final item = controller.list2[index];
          return _buildOptionsItemView(item.$1, 18.w, item.$2, 13.w);
        },
      ),
    );
  }

  _buildOptionsItemView(
      String image, double imageSize, String title, double textSize) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ImageView(
          src: image,
          width: imageSize,
          height: imageSize,
        ),
        5.verticalSpace,
        TextView(
          text: title,
          fontSize: textSize,
          color: COLOR.white,
        ),
      ],
    ).onOpaqueTap(() => controller.onClick(title));
  }
}
