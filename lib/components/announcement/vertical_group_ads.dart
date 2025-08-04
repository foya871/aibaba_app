/*
 * @Author: wdz
 * @Date: 2025-07-08 11:58:25
 * @LastEditTime: 2025-07-09 17:59:24
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/components/announcement/vertical_group_ads.dart
 */
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/ad_jump.dart';
import '../ad/ad_info_model.dart';
import '../image_view.dart';

class VerticalGroupAds extends StatelessWidget {
  final List<AdInfoModel> models;
  final VoidCallback? dismiss;
  const VerticalGroupAds({
    super.key,
    required this.models,
    this.dismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 355.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            constraints: BoxConstraints(
                maxHeight: 610.w, minWidth: 355.w, maxWidth: 355.w),
            child: SingleChildScrollView(
              child: Wrap(
                runSpacing: 5.w,
                children: models
                    .map((e) => ImageView(
                          src: e.adImage,
                          width: 355.w,
                          height: 200.w,
                          borderRadius: BorderRadius.circular(5.w),
                        ).onTap(() => kAdjump(e)))
                    .toList(),
              ),
            ),
          ),
          10.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white).onTap(dismiss)
        ],
      ),
    );
  }
}
