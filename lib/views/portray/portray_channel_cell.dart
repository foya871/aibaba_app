import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/portray/portray_cell_model.dart';
import 'package:aibaba_app/model/portray/portray_channel_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/portray/portray_cell.dart';
import 'package:aibaba_app/views/portray/portray_more_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PortrayChannelCell extends StatelessWidget {
  const PortrayChannelCell({
    super.key,
    required this.model,
  });

  final PortrayChannelModel model;

  @override
  Widget build(BuildContext context) {
    var list = <PortrayCellModel>[];
    if (model.portrayList != null && model.portrayList!.isNotEmpty) {
      if (model.portrayList!.length > 6) {
        list = model.portrayList!.sublist(0, 6);
      } else {
        list = model.portrayList!;
      }
    }
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Image.asset(
                  AppImagePath.portray_channel_icon,
                  width: 15.w,
                  height: 15.w,
                ),
                Text(
                  model.stationName ?? '',
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 15.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(left: 5.w),
              ],
            ).marginOnly(left: 10.w),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                children: <Widget>[
                  Text(
                    '更多',
                    style: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 11.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Image.asset(
                    AppImagePath.community_arrow,
                    width: 10.w,
                    height: 10.w,
                  ),
                ],
              ).onOpaqueTap(() {
                Navigator.push(
                  Get.context!,
                  MaterialPageRoute(
                    builder: (context) => PortrayMoreListPage(
                      stationId: model.stationId ?? 0,
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
        if (list.isNotEmpty)
          Wrap(
            spacing: 5.w,
            runSpacing: 10.w,
            children: list.asMap().entries.map((e) {
              var portray = e.value;
              return PortrayCell(
                portray: portray,
              );
            }).toList(),
          ).marginOnly(top: 5.w),
      ],
    ).marginOnly(bottom: 15.w).onOpaqueTap(() {});
  }
}
