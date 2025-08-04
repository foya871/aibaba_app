/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 09:05:46
 * @LastEditTime: 2024-10-12 09:12:57
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /aibaba_app/lib/src/views/player/views/comment_sub_cell.dart
 */
import 'package:aibaba_app/routes/routes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aibaba_app/assets/styles.dart';
import 'package:aibaba_app/components/circle_image.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/comment/comment_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/image_view.dart';

/// 二极评论View
class CommentSubCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  final void Function(CommentModel) likeTap;

  const CommentSubCell(
      {super.key,
      required this.model,
      required this.tap,
      required this.likeTap});

  @override
  State<StatefulWidget> createState() {
    return CommentSubCellState();
  }
}

class CommentSubCellState extends State<CommentSubCell> {
  _buildLogo() {
    return CircleImage.network(
      widget.model.logo,
      size: 25.w,
    );
  }

  _buildLikeAndReply() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(width: 8.w),
        Text('回复', style: kTextStyle(COLOR.color_A1A1A1, fontsize: 12.w))
            .marginLeft(20.w)
            .onOpaqueTap(() {
          widget.tap(widget.model);
        }),
      ],
    ).marginTop(15.w);
  }

  _buildRight() {
    debugPrint('widget.model  =${widget.model}');
    return Container(
      width: 1.sw,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
          color: COLOR.color_2D2D2D, borderRadius: BorderRadius.circular(5.w)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                    text: widget.model.nickName,
                    style: kTextStyle(COLOR.color_66aee3, fontsize: 12.w)),
                _buildReplayCenterText(),
                _buildReplayName(),
                _buildReplaySymbol(),
                WidgetSpan(child: SizedBox(width: 5.w)),
                TextSpan(
                  text: widget.model.content,
                  style: kTextStyle(COLOR.white, fontsize: 12.w),
                ),
              ],
            ),
          ),
          if (widget.model.img.isNotEmpty) 7.verticalSpace,
          if (widget.model.img.isNotEmpty)
            ImageView(
              src: widget.model.img ?? '',
              width: 150.w,
              height: 85.w,
              borderRadius: BorderRadius.circular(5.w),
            ).onOpaqueTap(() {
              var pictures = <String>[];
              pictures.add(widget.model.img ?? '');
              Get.toImageViewer(pictures);
            }),
          // _buildLikeAndReply(),
        ],
      ),
    ).onTap(() {
      widget.tap(widget.model);
    });
  }

  _buildReplayName() {
    return widget.model.beUserName.isNotEmpty
        ? TextSpan(
            text: widget.model.beUserName,
            style: kTextStyle(COLOR.color_66aee3, fontsize: 12.w))
        : const WidgetSpan(child: SizedBox());
  }

  _buildReplaySymbol() {
    return TextSpan(
        text: ':', style: kTextStyle(COLOR.color_66aee3, fontsize: 12.w));
  }

  _buildReplayCenterText() {
    return widget.model.beUserName.isNotEmpty
        ? TextSpan(
            text: " 回复 ", style: kTextStyle(COLOR.color_B7B7B7, fontsize: 12.w))
        : const WidgetSpan(child: SizedBox());
  }

  @override
  Widget build(BuildContext context) {
    return _buildRight();
  }
}
