import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/app_utils.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import '../../../utils/ad_jump.dart';
import 'business_page_controller.dart';

class BusinessPage extends GetView<BusinessPageController> {
  const BusinessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return AppBgView(
      width: double.infinity,
      height: double.infinity,
      imagePath: AppImagePath.mine_business_bg,
      fit: BoxFit.fill,
      alignment: Alignment.topLeft,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonAppbar(
              title: const Text("商务合作"),
              centerTitle: true,
              backgroundColor: COLOR.transparent,
              shadowColor: COLOR.transparent,
              elevation: 0,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                15.verticalSpace,
                _buildTitleView('官方用户交流社区群'),
                5.verticalSpace,
                _buildDescView('一起看片 一起分享心得'),
                5.verticalSpace,
                Obx(() => _buildListView(controller.officialGroup, 0)),
                20.verticalSpace,
                _buildTitleView('商务合作'),
                5.verticalSpace,
                _buildDescView('代理合作/商务合作'),
                5.verticalSpace,
                Obx(() => _buildListView(controller.businessCooperation, 1)),
                20.verticalSpace,
                _buildTitleView('永久网址'),
                5.verticalSpace,
                Obx(() => _buildListView(controller.permanentAddressDomain, 2)),
              ],
            ).marginHorizontal(15.w),
          ],
        ),
      ),
    );
  }

  _buildTitleView(String title) {
    return TextView(text: title, fontSize: 18.w, color: COLOR.white);
  }

  _buildDescView(String value) {
    return TextView(text: value, fontSize: 15.w, color: COLOR.color_8e8e93);
  }

  _buildListView(List<dynamic> list, int type) {
    return list.isEmpty
        ? const SizedBox.shrink()
        : AppBgView(
            radius: 5.w,
            backgroundColor: COLOR.color_2D2D2D,
            padding: EdgeInsets.all(15.w),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: list.length,
              itemBuilder: (context, index) {
                if (type == 2) {
                  return _buildItem2View(list[index].link ?? "");
                }
                return _buildItemView(
                    list[index].name ?? "", list[index].link ?? "");
              },
              separatorBuilder: (context, index) => 15.verticalSpace,
            ),
          );
  }

  _buildItemView(String name, String link) {
    return Row(
      children: [
        ImageView(
          src: AppImagePath.app_default_telegram,
          width: 40.w,
          height: 40.w,
        ),
        10.horizontalSpace,
        Expanded(
          child: TextView(
            text: name,
            fontSize: 15.w,
            color: COLOR.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        AppBgView(
          width: 80.w,
          height: 30.w,
          radius: 15.w,
          backgroundColor: COLOR.themeSelectedColor,
          text: "立即加入",
          textColor: COLOR.white,
          textSize: 14.w,
          onTap: () {
            jumpExternalAddress(link, null);
          },
        ),
      ],
    );
  }

  _buildItem2View(String link) {
    return Row(
      children: [
        TextView(
          text: "网址：$link",
          fontSize: 15.w,
          color: COLOR.white,
          fontWeight: FontWeight.w500,
        ),
        const Spacer(),
        AppBgView(
          width: 80.w,
          height: 30.w,
          radius: 15.w,
          backgroundColor: COLOR.themeSelectedColor,
          text: "复制",
          textColor: COLOR.white,
          textSize: 14.w,
          onTap: () {
            AppUtils.copyToClipboard(link);
          },
        ),
      ],
    );
  }
}
