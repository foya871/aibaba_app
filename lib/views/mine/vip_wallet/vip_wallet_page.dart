import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/pay/model/gold_model.dart';
import 'package:aibaba_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/app_bar/common_appbar.dart';
import '../../../utils/color.dart';
import 'vip_wallet_page_controller.dart';

class VipWalletPage extends GetView<VipWalletPageController> {
  const VipWalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBarView(),
      body: TabBarView(
        controller: controller.tabController,
        children: [
          _buildVipView(),
          _buildWalletView(),
        ],
      ),
    );
  }

  AppBar _buildAppBarView() {
    return CommonAppbar(
      title: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs,
        isScrollable: false,
        tabAlignment: TabAlignment.center,
        labelColor: COLOR.white,
        unselectedLabelColor: COLOR.white,
        indicator: EasyFixedIndicator(
          width: 10.w,
          height: 3.w,
          color: COLOR.themeSelectedColor,
        ),
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: TextStyle(fontSize: 18.w, fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontSize: 15.w),
      ),
      actions: [
        TextView(
          text: '充值记录',
          color: Colors.white,
          fontSize: 15.w,
        ).onOpaqueTap(() => Get.toNamed(
              Routes.mineRechargeRecord,
              arguments: (controller.tabController.index) + 2,
            )),
        15.horizontalSpace,
      ],
    );
  }

  _buildVipView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
            child: Column(
              children: [
                _buildVipCardImageView(),
                10.verticalSpace,
                _buildVipCardListView(),
                10.verticalSpace,
                ImageView(
                  src: AppImagePath.mine_vip_desc_hint,
                  height: 18.w,
                ),
                8.verticalSpace,
                _buildVipDescListView(),
              ],
            ),
          ),
        ),
        Obx(() => AppBgView(
              height: 44.w,
              radius: 22.w,
              imagePath: AppImagePath.app_default_button_bg,
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              text: '¥${controller.currentVipModel.value.disPrice ?? 0} 立即支付',
              textColor: COLOR.white,
              textSize: 15.w,
              onTap: () => controller.startPay(),
            )),
        30.verticalSpace,
      ],
    );
  }

  ///VIP 选中的图片
  _buildVipCardImageView() {
    return Obx(() => ImageView(
          src: controller.currentVipModel.value.cardImg ?? "",
          width: double.infinity,
          height: 175.w,
          fit: BoxFit.fill,
        ));
  }

  ///VIP 卡片列表
  _buildVipCardListView() {
    return SizedBox(
      width: double.infinity,
      child: Obx(() => Wrap(
            spacing: 10.w,
            runSpacing: 10.w,
            alignment: WrapAlignment.start,
            children: controller.vipList.map((item) {
              return Obx(() {
                final isSelected = controller.currentVipModel.value == item;
                return AppBgView(
                  imagePath: isSelected
                      ? AppImagePath.mine_vip_item_check_bg
                      : AppImagePath.mine_vip_item_uncheck_bg,
                  fit: BoxFit.fill,
                  width: 105.w,
                  height: 85.w,
                  onTap: () {
                    controller.currentVipModel.value = item;
                    controller.currentVipDesc.value = item.desc ?? [];
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextView(
                        text: '¥${item.disPrice ?? 0}',
                        fontSize: 20.w,
                        color: COLOR.white,
                        fontWeight: FontWeight.bold,
                      ),
                      7.5.verticalSpace,
                      TextView(
                        text: item.cardName ?? '',
                        fontSize: 15.w,
                        color: COLOR.white,
                      ),
                    ],
                  ),
                );
              });
            }).toList(),
          )),
    );
  }

  ///VIP Desc List
  _buildVipDescListView() {
    return AppBgView(
      width: double.infinity,
      radius: 10.w,
      backgroundColor: COLOR.color_2D2D2D,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.w),
      child: Obx(() => ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: controller.currentVipDesc.length,
            itemBuilder: (context, index) {
              final desc = controller.currentVipDesc[index];
              return Row(
                children: [
                  TextView(text: 'VIP资源', fontSize: 13.w, color: COLOR.white),
                  10.horizontalSpace,
                  Expanded(
                    child: TextView(
                      text: desc.desc ?? "",
                      fontSize: 12.w,
                      color: COLOR.color_8e8e93,
                    ),
                  ),
                ],
              );
            },
            separatorBuilder: (context, index) => 15.verticalSpace,
          )),
    );
  }

  _buildWalletView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
            child: Column(
              children: [
                _buildWalletHeadView(),
                10.verticalSpace,
                _buildWalletGoldListView(),
              ],
            ),
          ),
        ),
        Obx(() => AppBgView(
              height: 44.w,
              radius: 22.w,
              imagePath: AppImagePath.app_default_button_bg,
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              text: '¥${controller.currentGoldModel.value.price ?? 0} 立即支付',
              textColor: COLOR.white,
              textSize: 15.w,
              onTap: () => controller.startPay(),
            )),
        30.verticalSpace,
      ],
    );
  }

  _buildWalletHeadView() {
    return AppBgView(
      width: double.infinity,
      height: 132.w,
      radius: 10.w,
      backgroundColor: COLOR.color_9E1Db8,
      child: Row(
        children: [
          Expanded(
              child: _buildWalletHeadItemView(
            '金币余额',
            '${controller.userService.assets.gold ?? 0}',
            '余额明细',
          )),
          Expanded(
              child: _buildWalletHeadItemView(
            '收益余额',
            '${controller.userService.assets.gold ?? 0}',
            '收益提现',
          )),
        ],
      ),
    );
  }

  _buildWalletHeadItemView(
    String title,
    String amount,
    String buttonText,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextView(text: title, fontSize: 15.w, color: COLOR.white),
        TextView(
          text: amount,
          fontSize: 40.w,
          color: COLOR.white,
          fontWeight: FontWeight.w600,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextView(text: buttonText, fontSize: 13.w, color: COLOR.white),
            5.horizontalSpace,
            Icon(Icons.arrow_forward_ios, size: 12.w, color: COLOR.white),
          ],
        ).onOpaqueTap(() {
          if (buttonText == '余额明细') {
            Get.toNamed(Routes.mineRechargeRecord, arguments: 0);
          } else if (buttonText == '收益提现') {
            Get.toNamed(Routes.withdraw);
          }
        }),
      ],
    );
  }

  _buildWalletGoldListView() {
    return Obx(() => GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.goldList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 10.w,
            childAspectRatio: 1.12, // Adjust the aspect ratio as needed
          ),
          itemBuilder: (context, index) {
            return _buildWalletGoldItemView(controller.goldList[index]);
          },
        ));
  }

  _buildWalletGoldItemView(GoldModel item) {
    return SizedBox(
      height: 100.w,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Obx(() {
            final isSelected = controller.currentGoldModel.value == item;
            return AppBgView(
              width: double.infinity,
              height: 90.w,
              imagePath: isSelected
                  ? AppImagePath.mine_vip_gold_check_bg
                  : AppImagePath.mine_vip_gold_uncheck_bg,
              fit: BoxFit.fill,
              onTap: () => controller.currentGoldModel.value = item,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextView(
                    text: '${item.goldNum ?? 0}金币',
                    fontSize: 20.w,
                    color: isSelected ? COLOR.white : COLOR.color_8e8e93,
                    fontWeight: FontWeight.bold,
                  ),
                  7.5.verticalSpace,
                  TextView(
                    text: '¥${item.price ?? 0}',
                    fontSize: 15.w,
                    color: isSelected ? COLOR.white : COLOR.color_8e8e93,
                  ),
                ],
              ),
              // child: Row(
              //   children: [
              //     Expanded(
              //       flex: 4,
              //       child: TextView(
              //         text: '${item.goldNum ?? 0}金币',
              //         fontSize: 18.w,
              //         color: isSelected ? COLOR.color_d439fe : COLOR.white,
              //         fontWeight: FontWeight.bold,
              //       ),
              //     ),
              //     Expanded(
              //       flex: 7,
              //       child: Center(
              //         child: TextView(
              //           text: '赠送${item.freeGoldNum}天会员',
              //           fontSize: 15.w,
              //           color: COLOR.white,
              //         ),
              //       ),
              //     ),
              //     Expanded(
              //       flex: 5,
              //       child: Center(
              //         child: TextView(
              //           text: '¥${item.price ?? 0}',
              //           fontSize: 15.w,
              //           color: COLOR.white,
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
            );
          }),
          if ((item.freeGoldNum ?? 0) > 0)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Row(
                children: [
                  AppBgView(
                    height: 20.w,
                    imagePath: AppImagePath.mine_vip_gold_free_bg,
                    fit: BoxFit.fill,
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    text: '赠${item.freeGoldNum}金币',
                    textColor: COLOR.white,
                    textSize: 12.w,
                  ),
                  const Spacer(),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
