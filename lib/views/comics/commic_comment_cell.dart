import 'package:aibaba_app/components/circle_image.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/model/comment/comment_dynamic_model.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommentCell extends StatefulWidget {
  const CommentCell({
    super.key,
    required this.model,
    required this.nickName,
  });

  final CommentDynamicModel model;
  final String nickName;

  @override
  State createState() => _CommentCellState();
}

class _CommentCellState extends State<CommentCell> {
  @override
  Widget build(BuildContext context) {
    var vipType = widget.model.vipType ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              widget.model.logo ?? '',
              size: 35.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      widget.model.nickName ?? '',
                      style: TextStyle(
                        color: COLOR.color_9B9B9B,
                        fontSize: 12.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Text(
                  Utils.dateAgo(widget.model.createdAt ?? ''),
                  style: TextStyle(
                    color: COLOR.color_b7b7b7,
                    fontSize: 11.w,
                  ),
                )
              ],
            ).marginOnly(left: 5.w),
          ],
        ),
        if (widget.model.img != null && widget.model.img != '')
          ImageView(
            src: widget.model.img ?? '',
            width: 150.w,
            height: 85.w,
            borderRadius: BorderRadius.circular(5.w),
          ).marginOnly(left: 40.w, top: 5.w).onOpaqueTap(() {
            var pictures = <String>[];
            pictures.add(widget.model.img ?? '');
            Get.toImageViewer(pictures);
          }),
        Text(
          widget.model.content ?? '',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 12.w,
            height: 1.5,
          ),
        ).marginOnly(left: 40.w, top: 5.w),
      ],
    ).marginOnly(left: 10.w, right: 10.w, bottom: 10.w);
  }
}
