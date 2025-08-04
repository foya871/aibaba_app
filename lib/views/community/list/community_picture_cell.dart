import 'package:aibaba_app/assets/styles.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/community/community_model.dart';
import 'package:aibaba_app/model/community/community_video_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

class CommunityPictureCell extends StatelessWidget {
  CommunityPictureCell({
    super.key,
    required this.model,
  });

  final CommunityModel model;
  var pictures = <String>[];
  var hasVideo = false;
  var video = CommunityVideoModel.fromJson({});
  var coverImg = '';
  var num = 0;

  void setPicture() {
    if (model.images != null) {
      for (final image in model.images!) {
        pictures.add(image);
      }
    }

    final video = model.video;
    if (video != null) {
      hasVideo = true;
      coverImg = video.coverImg ?? '';
    }

    if (hasVideo) {
      if (pictures.length > 2) {
        num = pictures.length - 2;
        pictures = pictures.sublist(0, 2);
      }
      pictures.insert(0, coverImg);
    } else {
      if (pictures.length > 3) {
        num = pictures.length - 2;
        pictures = pictures.sublist(0, 3);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    setPicture();
    if (pictures.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 5.w,
      runSpacing: 5.w,
      children: pictures.asMap().entries.map((e) {
        var index = e.key;
        return Stack(
          children: <Widget>[
            ImageView(
              src: e.value,
              width: ((ScreenUtil().screenWidth - 51.w) / 3),
              height: ((ScreenUtil().screenWidth - 51.w) / 3),
              borderRadius: BorderRadius.circular(10.w),
            ),
            if (index == 0 && hasVideo)
              Positioned(
                top: 0,
                bottom: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset(
                    AppImagePath.community_video_play,
                    width: 35.w,
                    height: 35.w,
                  ),
                ),
              ),
            if ((index == pictures.length - 1) && num > 0)
              Positioned(
                top: 0,
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  width: ((ScreenUtil().screenWidth - 51.w) / 3),
                  height: ((ScreenUtil().screenWidth - 51.w) / 3),
                  decoration: BoxDecoration(
                    color: COLOR.translucent_50,
                    borderRadius: BorderRadius.circular(10.w),
                  ),
                  child: Center(
                    child: Text(
                      '+$num',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 20.w,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      }).toList(),
    ).marginOnly(top: 5.w);
  }
}
