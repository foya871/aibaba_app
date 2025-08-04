/*
 * @Author: wdz
 * @Date: 2025-05-26 15:15:31
 * @LastEditTime: 2025-07-08 09:50:47
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/community/widget/community_ad.dart
 */
import 'package:aibaba_app/components/ad/ad_enum.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/utils/ad_jump.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

import '../../../components/ad/ad_info_model.dart';
import '../../../components/ad/ad_utils.dart';

class CommunityAd extends StatelessWidget {
  CommunityAd({
    super.key,
    required this.address,
  });

  final AdApiType address;
  var ads = <AdInfoModel>[];

  @override
  Widget build(BuildContext context) {
    ads = adHelper.getAdLoadInOrder(address);
    return Wrap(
      spacing: 10.w,
      runSpacing: 10.w,
      children: ads.asMap().entries.map((e) {
        var ad = e.value;
        return Column(
          children: <Widget>[
            ImageView(
              src: ad.adImage ?? '',
              width: ((ScreenUtil().screenWidth - 60.w) / 5),
              height: ((ScreenUtil().screenWidth - 60.w) / 5),
              borderRadius: BorderRadius.circular(10.w),
            ),
            Text(
              (ad.adName != null && ad.adName!.length > 4)
                  ? ad.adName!.substring(0, 4)
                  : (ad.adName ?? ''),
              style: TextStyle(
                color: COLOR.white,
                fontSize: 11.w,
                fontWeight: FontWeight.w500,
              ),
            ).marginOnly(top: 6.w),
          ],
        ).onOpaqueTap(() {
          kAdjump(ad);
        });
      }).toList(),
    );
  }
}
