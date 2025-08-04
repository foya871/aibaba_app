/*
 * @Author: wdz
 * @Date: 2025-05-17 09:01:27
 * @LastEditTime: 2025-07-08 10:34:31
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/douyin/short_video_player/common/ad/short_v_p_pause_ad.dart
 */
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../../../../components/ad/ad_enum.dart';
import '../../../../../components/ad/ad_info_model.dart';
import '../../../../../components/ad/ad_utils.dart';
import '../../../../../components/ad_banner/rect_ad.dart';
import '../../../../../generate/app_image_path.dart';
import '../short_v_p_pause_widget.dart';

class ShortVPPauseAd extends StatefulWidget {
  final VoidCallback play;
  const ShortVPPauseAd({super.key, required this.play});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortVPPauseAd> {
  AdInfoModel? ad;
  bool _adClosed = false;

  @override
  void initState() {
    ad = adHelper.getAdInfo(AdApiType.INVALID);
    super.initState();
  }

  Widget _buildAd() => RectAd(
        ad!,
        width: 160.w,
        height: 98.w,
        fit: BoxFit.cover,
        borderRadius: BorderRadius.zero,
      );

  Widget _buildClose() => Image.asset(
        AppImagePath.short_close_ad,
        width: 18.w,
        height: 18.w,
      ).onTap(() {
        widget.play();
        _adClosed = true;
        setState(() {});
      });

  @override
  Widget build(BuildContext context) {
    if (ad == null || _adClosed) return const ShortVPPauseWidget();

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
