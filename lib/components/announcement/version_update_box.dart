import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';
import '../../generate/app_image_path.dart';
import '../../model/announcement/app_update.dart';
import '../../utils/ad_jump.dart';
import '../../utils/color.dart';
import '../../utils/context_link.dart';
import '../easy_button.dart';
import '../text_view.dart';

class VersionUpdateBox extends StatelessWidget {
  final AppUpdateModel model;
  final VoidCallback? dismiss;
  final String? androidApkURL;
  const VersionUpdateBox({
    super.key,
    required this.model,
    this.dismiss,
    this.androidApkURL,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      height: 350.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImagePath.ann_version_update_bg),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          80.verticalSpaceFromWidth,
          TextView(
            text: "v${model.versionNum ?? ''}",
            style: kTextStyle(Colors.black,
                fontsize: 25.w, weight: FontWeight.bold),
          ),
          5.verticalSpaceFromWidth,
          TextView(
            text: "重要版本，为保证您的使用体验，请尽快升级到最新版本！",
            style: kTextStyle(Colors.black,
                fontsize: 15.w, weight: FontWeight.bold),
          ),
          10.verticalSpaceFromWidth,
          Expanded(
            child: SingleChildScrollView(
              child: Text.rich(
                  TextSpan(
                    children: contextLink(
                      " ${model.info}",
                      TextStyle(color: COLOR.color_08b4fd, fontSize: 14.w),
                    ),
                  ),
                  style: TextStyle(color: Colors.black, fontSize: 13.w)),
            ),
          ),
          Center(
            child: EasyButton.child(
              Image.asset(AppImagePath.ann_update_ok,
                  width: 200.w, height: 73.w),
              width: 200.w,
              height: 73.w,
              onTap: () {
                if (androidApkURL != null) {
                  ///
                  jumpExternalAddress(androidApkURL!, null);
                } else {
                  ///
                  jumpExternalAddress(model.link ?? '', null);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
