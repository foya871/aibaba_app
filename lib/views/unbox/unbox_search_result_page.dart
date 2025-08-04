import 'package:aibaba_app/components/easy_toast.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/unbox/unbox_info_page_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class UnboxSearchResultPage extends StatelessWidget {
  UnboxSearchResultPage({super.key});

  final UnboxInfoPageController controller =
      Get.find<UnboxInfoPageController>();

  _buildDefault() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Image.asset(
          AppImagePath.unbox_search,
          width: 80.w,
          height: 80.w,
        ),
        Text(
          '未进行查询',
          style: TextStyle(
            color: COLOR.color_8e8e93,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 5.w),
      ],
    );
  }

  _buildEmpty() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Image.asset(
          AppImagePath.unbox_empty,
          width: 80.w,
          height: 80.w,
        ),
        Text(
          '本次未查询到相关信息，消耗',
          style: TextStyle(
            color: COLOR.color_8e8e93,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 5.w),
        Text(
          '金币/次数已返回',
          style: TextStyle(
            color: COLOR.color_8e8e93,
            fontSize: 14.w,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: double.infinity,
            height: 380.w,
            decoration: BoxDecoration(
              color: COLOR.color_2D2D2D,
              borderRadius: BorderRadius.circular(5.w),
            ),
            child: Obx(() {
              return controller.success.value != true
                  ? Center(child: _buildDefault())
                  : (controller.success.value == true &&
                          controller.archive.value.info!.isNotEmpty)
                      ? SingleChildScrollView(
                          child: Text(
                            controller.archive.value.info ?? '',
                            style: TextStyle(
                              color: COLOR.white,
                              fontSize: 14.w,
                            ),
                          ),
                        ).marginAll(10.w)
                      : Center(child: _buildEmpty());
            }),
          ),
          Image.asset(
            AppImagePath.unbox_copy,
            width: 355.w,
            height: 45.w,
          ).marginOnly(top: 15.w).onOpaqueTap(() async {
            if (controller.archive.value.info!.isEmpty) {
              EasyToast.show('暂无查询结果');
              return;
            }
            await Clipboard.setData(
                ClipboardData(text: controller.archive.value.info ?? ''));
            EasyToast.show('复制成功');
          }),
        ],
      ).marginOnly(left: 14.w, right: 14.w),
    );
  }
}
