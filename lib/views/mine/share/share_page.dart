import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/rich_text_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/app_utils.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/permissions_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

import 'share_page_controller.dart';

class SharePage extends GetView<SharePageController> {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.transparent,
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return AppBgView(
      width: double.infinity,
      height: double.infinity,
      imagePath: AppImagePath.mine_share_bg,
      fit: BoxFit.fill,
      alignment: Alignment.topLeft,
      child: SingleChildScrollView(
        child: Column(
          children: [
            CommonAppbar(
              backgroundColor: COLOR.transparent,
              shadowColor: COLOR.transparent,
              elevation: 0,
            ),
            ImageView(
              src: AppImagePath.mine_share_head_bg,
              width: double.infinity,
              height: 200.w,
              fit: BoxFit.fitWidth,
            ),
            Column(
              children: [
                _buildCodeView(),
                20.verticalSpace,
                const ImageView(
                  src: AppImagePath.mine_share_stup,
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                ),
                20.verticalSpace,
              ],
            ).marginHorizontal(10.w),
          ],
        ),
      ),
    );
  }

  _buildCodeView() {
    return AppBgView(
      radius: 20.w,
      imagePath: AppImagePath.mine_share_code_bg,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.w),
      child: Row(
        children: [
          Obx(() => QrImageView(
                padding: EdgeInsets.all(5.w),
                data: controller.url.value,
                size: 90.w,
                backgroundColor: Colors.white,
              )),
          8.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ImageView(
                  src: AppImagePath.mine_share_invite,
                  width: double.infinity,
                  height: 26.w,
                  fit: BoxFit.fill,
                ),
                5.verticalSpace,
                Row(
                  children: [
                    TextView(
                      text: "推广码",
                      color: COLOR.white,
                      fontSize: 10.w,
                    ),
                    5.horizontalSpace,
                    Obx(() => TextView(
                          text: controller.inviteCode.value,
                          color: COLOR.white,
                          fontSize: 16.w,
                          fontWeight: FontWeight.w600,
                        )),
                  ],
                ),
                5.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: ImageView(
                        src: AppImagePath.mine_share_button_save,
                        height: 30.w,
                      ).onOpaqueTap(() async {
                        final status =
                            await PermissionsUtils.requestPhotosPermission();
                        if (!status) {
                          SmartDialog.showToast("请允许应用访问相册权限");
                          return;
                        }
                        SmartDialog.show(builder: (context) {
                          WidgetsBinding.instance
                              .addPostFrameCallback((_) async {
                            final capturedImage =
                                await controller.screenController.capture(
                                    delay: const Duration(milliseconds: 100));
                            if (capturedImage != null) {
                              await ImageGallerySaverPlus.saveImage(
                                  capturedImage);
                              SmartDialog.showToast("已保存到相册");
                            } else {
                              SmartDialog.dismiss();
                              SmartDialog.showToast("保存失败，请重试");
                            }
                          });
                          return _buildSaveCodeView();
                        });
                      }),
                    ),
                    5.horizontalSpace,
                    Expanded(
                      child: ImageView(
                        src: AppImagePath.mine_share_button_copy,
                        height: 30.w,
                      ).onOpaqueTap(
                          () => AppUtils.copyToClipboard(controller.url.value)),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildSaveCodeView() {
    return AppBgView(
      width: double.infinity,
      height: double.infinity,
      backgroundColor: COLOR.color_1F1F1F,
      onTap: () => SmartDialog.dismiss(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Screenshot(
            controller: controller.screenController,
            child: AppBgView(
              width: double.infinity,
              imagePath: AppImagePath.mine_share_save_bg,
              fit: BoxFit.fill,
              margin: EdgeInsets.only(left: 10.w, right: 10.w, bottom: 50.w),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  190.verticalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichTextView(
                        text: "官方地址：${controller.url.value}",
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 15.w,
                        ),
                        maxLines: 2,
                      ),
                      TextView(
                        text: "因包含成人内容，如微信、QQ等APP无法打开，请用浏览器或访问官方地址并输入邀请码注册",
                        color: COLOR.white,
                        fontSize: 13.w,
                      ),
                    ],
                  ),
                  15.verticalSpace,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextView(
                              text: "爱爸爸",
                              color: COLOR.white,
                              fontSize: 23.w,
                              fontWeight: FontWeight.w600,
                            ),
                            Row(
                              children: [
                                TextView(
                                  text: "推广码",
                                  color: COLOR.white,
                                  fontSize: 13.w,
                                ),
                                5.horizontalSpace,
                                Obx(() => TextView(
                                      text: controller.inviteCode.value,
                                      color: COLOR.white,
                                      fontSize: 23.w,
                                      fontWeight: FontWeight.w600,
                                    )),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Obx(() => QrImageView(
                            padding: EdgeInsets.all(5.w),
                            data: controller.url.value,
                            size: 73.w,
                            backgroundColor: Colors.white,
                          )),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
