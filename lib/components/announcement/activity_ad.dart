import 'package:aibaba_app/model/announcement/activity_model.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../generate/app_image_path.dart';
import '../../utils/ad_jump.dart';
import '../image_view.dart';

class ActivityAd extends StatelessWidget {
  final ActivityModel model;
  final VoidCallback? dismiss;
  final ValueNotifier<int> index;

  const ActivityAd({
    super.key,
    required this.model,
    this.dismiss,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ValueListenableBuilder(
              valueListenable: index,
              builder: (context, value, index) {
                return ImageView(
                  src: model.coverPicture ?? '',
                  width: 300.w,
                  fit: BoxFit.fitWidth,
                  defaultPlace: AppImagePath.app_default_placeholder_v,
                ).onTap(() => jumpExternalURL(model.actUrl ?? "",
                    adId: model.actId.toString()));
              }),
          10.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white).onTap(dismiss),
        ],
      ),
    );
  }
}
