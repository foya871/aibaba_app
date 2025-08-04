import 'package:aibaba_app/routes/routes.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/model/portray/portray_cell_model.dart';
import 'package:aibaba_app/utils/color.dart';

class PortrayCell extends StatelessWidget {
  const PortrayCell({
    super.key,
    required this.portray,
  });

  final PortrayCellModel portray;

  @override
  Widget build(BuildContext context) {
    var imgNum = portray.imgNum ?? 0;
    var title = portray.title ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Stack(
          children: <Widget>[
            ImageView(
              src: portray.coverImg ?? '',
              width: ((ScreenUtil().screenWidth - 30.w) / 3),
              height: 160.w,
              borderRadius: BorderRadius.circular(5.w),
            ),
            if (imgNum > 0)
              Positioned(
                top: 0,
                left: 0,
                child: Container(
                  height: 20.w,
                  decoration: BoxDecoration(
                    color: COLOR.color_1B1B1B70,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(0.w),
                      topRight: Radius.circular(0.w),
                      bottomRight: Radius.circular(5.w),
                      bottomLeft: Radius.circular(0.w),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '$imgNum张',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 12.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ).marginOnly(left: 5.w, right: 5.w),
                ),
              ),
          ],
        ),
        Text(
          (title.length > 8) ? title.substring(0, 8) : title,
          style: TextStyle(
            color: COLOR.white,
            fontSize: 13.w,
          ),
        ).marginOnly(top: 5.w),
      ],
    ).onOpaqueTap(() {
      Get.toPortrayDetail(portrayId: portray.portrayPicId ?? 0);
    });
  }
}
