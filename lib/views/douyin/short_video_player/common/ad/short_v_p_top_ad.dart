/*
 * @Author: wdz
 * @Date: 2025-05-30 14:21:21
 * @LastEditTime: 2025-07-08 09:50:02
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/douyin/short_video_player/common/ad/short_v_p_top_ad.dart
 */
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../../../../components/ad/ad_enum.dart';
import '../../../../../components/ad/ad_info_model.dart';
import '../../../../../components/ad/ad_utils.dart';
import '../../../../../components/ad_banner/rect_ad.dart';
import '../../../../../generate/app_image_path.dart';

class ShortVPTopAd extends StatefulWidget {
  const ShortVPTopAd({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortVPTopAd> {
  AdInfoModel? ad;
  static bool _adClosed = false; // 全局

  @override
  void initState() {
    ad = adHelper.getAdInfo(AdApiType.INVALID);
    super.initState();
  }

  Widget _buildAd() => RectAd(
        ad!,
        width: 80.w,
        height: 80.w,
        fit: BoxFit.cover,
        borderRadius: BorderRadius.zero,
      );

  Widget _buildClose() => Image.asset(
        AppImagePath.short_close_ad,
        width: 18.w,
        height: 18.w,
      ).onOpaqueTap(() {
        setState(() {
          _adClosed = true;
        });
      });

  @override
  Widget build(BuildContext context) {
    if (ad == null || _adClosed) return const SizedBox.shrink();
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _buildAd(),
        Positioned(
          right: -9.w,
          top: -9.w,
          child: _buildClose(),
        )
      ],
    );
  }
}
