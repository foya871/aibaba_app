import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/community/community_model.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/community/list/community_bottom_cell.dart';
import 'package:aibaba_app/views/community/list/community_picture_cell.dart';
import 'package:aibaba_app/views/community/list/community_top_cell.dart';
import 'package:aibaba_app/views/community/widget/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityCell extends StatelessWidget {
  const CommunityCell({
    super.key,
    required this.model,
    this.isUser,
  });

  final CommunityModel model;
  final bool? isUser;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.color_2D2D2D,
        borderRadius: BorderRadius.circular(10.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (isUser != true)
            CommunityTopCell(
              model: model,
            ).marginOnly(bottom: 10.w),
          ExpandableText(
            text: model.title ?? '',
          ),
          CommunityPictureCell(
            model: model,
          ),
          CommunityBottomCell(
            model: model,
          ),
          if (model.topics != null && model.topics!.isNotEmpty)
            Wrap(
              spacing: 10.w,
              runSpacing: 10.w,
              children: model.topics!.asMap().entries.map((e) {
                var topic = e.value;
                return Container(
                  height: 23.w,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: COLOR.color_cea3ff,
                      width: 0.5.w,
                    ),
                    borderRadius: BorderRadius.circular(11.w),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Image.asset(
                          AppImagePath.community_topic_icon,
                          width: 12.w,
                          height: 12.w,
                        ),
                        Text(
                          topic,
                          style: TextStyle(
                            color: COLOR.color_cea3ff,
                            fontSize: 12.w,
                          ),
                        ).marginOnly(left: 5.w),
                      ],
                    ),
                  ),
                ).marginOnly(bottom: 10.w).onOpaqueTap(() {
                  Get.toTopicDetail(topic: topic);
                });
              }).toList(),
            ),
        ],
      ).marginOnly(left: 10.w, top: 10.w, right: 10.w),
    ).marginOnly(left: 10.w, right: 10.w, bottom: 10.w).onOpaqueTap(() {
      Get.toCommunityDetail(dynamicId: model.dynamicId ?? 0);
    });
  }
}
