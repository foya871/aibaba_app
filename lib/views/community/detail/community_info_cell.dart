import 'package:aibaba_app/assets/styles.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/env/environment_service.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/community/community_info_model.dart';
import 'package:aibaba_app/model/community/community_model.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityInfoCell extends StatelessWidget {
  const CommunityInfoCell({
    super.key,
    required this.community,
    required this.model,
    required this.pictures,
    required this.success,
    this.isCover,
  });

  final CommunityModel community;
  final CommunityInfoModel model;
  final List<String> pictures;
  final bool? isCover;
  final Function success;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: model.type == 0
          ? Text(
              model.text ?? '',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 13.w,
                height: 1.5,
              ),
            ).marginOnly(bottom: 5.w)
          : model.type == 1
              ? ImageView(
                  src: model.image ?? '',
                  width: double.infinity,
                  height: 200.w,
                  borderRadius: Styles.borderRadius.all(5.w),
                ).marginOnly(bottom: 5.w).onOpaqueTap(() {
                  if (isCover == true) {
                    FocusManager.instance.primaryFocus?.unfocus();
                    return;
                  }
                  Get.toImageViewer(pictures, currentIndex: model.index);
                })
              : Stack(
                  children: <Widget>[
                    ImageView(
                      src: model.video?.coverImg ?? '',
                      width: double.infinity,
                      height: 200.w,
                      borderRadius: Styles.borderRadius.all(5.w),
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      right: 0,
                      bottom: 0,
                      child: Center(
                        child: Image.asset(
                          AppImagePath.community_video_play,
                          width: 45.w,
                          height: 45.w,
                        ),
                      ),
                    ),
                  ],
                ).marginOnly(bottom: 5.w).onOpaqueTap(() {
                  if (isCover == true) {
                    FocusManager.instance.primaryFocus?.unfocus();
                    return;
                  }
                  if (community.canWatch == true) {
                    if (model.video == null) return;
                    final video = model.video!;
                    final playPath = Environment.buildAuthPlayUrlString(
                        videoUrl: video.videoUrl, authKey: video.authKey);
                    Get.toVideoBoxByURL(url: playPath);
                  } else {
                    success();
                  }
                }),
    );
  }
}
