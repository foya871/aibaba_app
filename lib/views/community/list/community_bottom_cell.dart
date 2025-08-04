import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/community/community_model.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityBottomCell extends StatefulWidget {
  const CommunityBottomCell({
    super.key,
    required this.model,
  });

  final CommunityModel model;

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityBottomCell> {
  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );

    if (result) {
      setState(() {
        if (isLike == true) {
          widget.model.fakeLikes = (widget.model.fakeLikes! - 1);
        } else {
          widget.model.fakeLikes = (widget.model.fakeLikes! + 1);
        }
        widget.model.isLike = !isLike;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            children: <Widget>[
              Image.asset(
                AppImagePath.community_watch,
                width: 16.w,
                height: 16.w,
              ),
              Text(
                Utils.numFmt(widget.model.fakeWatchTimes ?? 0),
                style: TextStyle(
                  color: COLOR.color_8e8e93,
                  fontSize: 13.w,
                ),
              ).marginOnly(left: 5.w),
            ],
          ),
          Row(
            children: <Widget>[
              Image.asset(
                widget.model.isLike == true
                    ? AppImagePath.community_praise
                    : AppImagePath.community_praise_no,
                width: 16.w,
                height: 16.w,
              ),
              Text(
                Utils.numFmt(widget.model.fakeLikes ?? 0),
                style: TextStyle(
                  color: COLOR.color_8e8e93,
                  fontSize: 13.w,
                ),
              ).marginOnly(left: 5.w),
            ],
          ).onOpaqueTap(() {
            communityPraise(
                widget.model.dynamicId ?? 0, widget.model.isLike ?? false);
          }),
          Row(
            children: <Widget>[
              Image.asset(
                AppImagePath.community_comment,
                width: 16.w,
                height: 16.w,
              ),
              Text(
                Utils.numFmt(widget.model.commentNum ?? 0),
                style: TextStyle(
                  color: COLOR.color_8e8e93,
                  fontSize: 13.w,
                ),
              ).marginOnly(left: 5.w),
            ],
          ),
          Row(
            children: <Widget>[
              Image.asset(
                AppImagePath.community_share,
                width: 16.w,
                height: 16.w,
              ),
              Text(
                Utils.numFmt(widget.model.shareTimes ?? 0),
                style: TextStyle(
                  color: COLOR.color_8e8e93,
                  fontSize: 13.w,
                ),
              ).marginOnly(left: 5.w),
            ],
          ).onOpaqueTap(() {
            Get.toShare();
          }),
        ],
      ),
    );
  }
}
