import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../generate/app_image_path.dart';
import '../../model/announcement/announcement.dart';
import '../../utils/color.dart';
import '../../utils/context_link.dart';
import '../easy_button.dart';

class NoticeBox extends StatelessWidget {
  final AnnouncementModel model;
  final VoidCallback? dismiss;
  const NoticeBox({
    super.key,
    required this.model,
    this.dismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      height: 300.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            AppImagePath.ann_notice_bg,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          55.verticalSpaceFromWidth,
          Expanded(
            child: SingleChildScrollView(
              child: Text.rich(
                  TextSpan(
                    children: contextLink(
                      " ${model.content ?? ''}",
                      TextStyle(color: COLOR.color_08b4fd, fontSize: 14.w),
                    ),
                  ),
                  style: TextStyle(color: Colors.black, fontSize: 14.w)),
            ),
          ),
          Center(
            child: EasyButton.child(
              width: 200.w,
              height: 65.w,
              Image.asset(AppImagePath.ann_ok, width: 200.w, height: 65.w),
              onTap: () => dismiss?.call(),
            ),
          ),
        ],
      ),
    );
  }
}
