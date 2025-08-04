import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/video/cdn_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/player_new/views/av_player_loading.dart';
import '../../../components/easy_button.dart';
import '../../../components/text_view.dart';
import '../../../http/api/api.dart';

/// 选择线路的底部弹框View
class ChooseLineNewView extends StatelessWidget {
  final ValueCallback<CdnRsp>? onTap;
  final String? selectedId;

  const ChooseLineNewView({
    super.key,
    this.selectedId,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Api.fetchCdnLines(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Container(
              decoration: BoxDecoration(
                  color: COLOR.color_2D2D2D,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10.w),
                      topRight: Radius.circular(10.w))),
              width: Get.width,
              height: 300.w,
              child: const AvPlayerLoading(),
            );
          }
          if (snapshot.hasError || snapshot.data?.isEmpty == true) {
            return Container(
              decoration: BoxDecoration(
                  color: COLOR.color_2D2D2D,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10.w),
                      topRight: Radius.circular(10.w))),
              width: Get.width,
              height: 300.w,
              child: const NoData(),
            );
          }
          final items = snapshot.data!;
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset(
                AppImagePath.player_icon_close,
                width: 30.w,
                height: 30.w,
              ).onTap(() => Get.back()).marginOnly(bottom: 5.w, right: 10.w),
              Container(
                height: 300.w,
                padding: EdgeInsets.only(bottom: 10.w),
                decoration: BoxDecoration(
                    color: COLOR.color_2D2D2D,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10.w),
                        topRight: Radius.circular(10.w))),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 45.w,
                      child: Center(
                        child: TextView(
                          text: "播放线路",
                          fontSize: 17.w,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    Divider(
                      color: COLOR.color_1F1F1F,
                      thickness: 1.w,
                    ),
                    25.verticalSpace,
                    SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Wrap(
                        spacing: 10.w,
                        runSpacing: 10.w,
                        children: items.map((item) {
                          final isSelected = selectedId == item.id;
                          final bgColor = isSelected
                              ? COLOR.color_FFCD75
                              : Colors.transparent;
                          final borderColor = isSelected
                              ? Colors.transparent
                              : COLOR.color_cea3ff;
                          final textColor =
                              isSelected ? COLOR.themColor : COLOR.color_cea3ff;
                          return Stack(
                            children: [
                              EasyButton(
                                item.line ?? '',
                                borderRadius: BorderRadius.circular(10.w),
                                width: (Get.width - 40.w) / 2,
                                height: 40.w,
                                borderColor: borderColor,
                                backgroundColor: bgColor,
                                textStyle: TextStyle(
                                    color: textColor,
                                    fontSize: 15.w,
                                    fontWeight: FontWeight.w500),
                                onTap: () => onTap?.call(item),
                              ),
                              if (isSelected)
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: ImageView(
                                    src: AppImagePath.player_icon_selected_line,
                                    width: 19.w,
                                    height: 19.w,
                                  ),
                                )
                            ],
                          );
                        }).toList(),
                      ).baseMarginHorizontal,
                    ),
                  ],
                ),
              ),
            ],
          );
        });
  }
}
