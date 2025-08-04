import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';

import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/portray/portray_detail_controller.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../components/app_bar/extend_transparent_app_bar.dart';
import '../../utils/color.dart';
import '../../utils/utils.dart';

class PortrayDetailPage extends GetView<PortrayDetailController> {
  const PortrayDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('PortrayDetailPage'),
      onVisibilityChanged: (VisibilityInfo info) {
        if (info.visibleFraction == 1) {
          controller.onShow();
        }
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: ExtendTransparentAppBar(
          backColor: COLOR.white,
          iconSize: 16.w,
        ),
        body: Obx(() {
          return Stack(
            children: [
              _buildImageChecker(),
              _buildIndicator(controller.pictures.length),
              _buildBottom(),
            ],
          );
        }),
      ),
    );
  }

  _buildIndicator(int length) {
    return Obx(() {
      return Positioned(
        left: 0,
        right: 0,
        top: 60.w,
        child: Text(
          "${controller.currentPage.value + 1}/$length",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.w,
          ),
        ),
      );
    });
  }

  _buildBottom() {
    return Obx(() {
      return Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        child: Container(
          padding: EdgeInsets.all(26.w),
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImagePath.portray_icon_bottom_bg),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildBottomItem(
                      AppImagePath.portray_icon_watch,
                      Utils.numFmt(
                          controller.detail.value.fakeWatchTimes ?? 0)),
                  _buildBottomItem(
                      (controller.detail.value.isLike ?? false)
                          ? AppImagePath.portray_icon_like_selected
                          : AppImagePath.portray_icon_like_normal,
                      Utils.numFmt(controller.detail.value.fakeLikeNum ?? 0),
                      onTap: controller.like),
                  _buildBottomItem(AppImagePath.portray_icon_share,
                      Utils.numFmt(controller.detail.value.fakeShareNum ?? 0),
                      onTap: Get.toShare),
                  _buildBottomItem(AppImagePath.portray_icon_download,
                      Utils.numFmt(controller.detail.value.downloadNum ?? 0),
                      onTap: controller.download),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }

  _buildBottomItem(String image, String text, {VoidCallback? onTap}) {
    return Row(
      children: [
        Image.asset(
          image,
          width: 16.w,
          height: 16.w,
        ),
        5.horizontalSpace,
        Text(
          text,
          style: TextStyle(
              color: COLOR.white, fontSize: 13.w, fontWeight: FontWeight.w500),
        ),
      ],
    ).onOpaqueTap(onTap);
  }

  _buildImageChecker() {
    return Obx(() {
      return Positioned.fill(
        child: PhotoViewGallery.builder(
          pageController: controller.pageController,
          scrollPhysics: controller.isScrollable.value
              ? const BouncingScrollPhysics()
              : const NeverScrollableScrollPhysics(),
          customSize: Size(Get.width, Get.height),
          builder: (BuildContext context, int index) {
            return PhotoViewGalleryPageOptions(
              imageProvider: controller.pictures[index],
              heroAttributes: PhotoViewHeroAttributes(
                tag: index.toString(),
              ),
            );
          },
          itemCount: controller.pictures.length,
          onPageChanged: (page) {
            controller.currentPage.value = page;
          },
        ),
      );
    });
  }
}
