import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import 'edit_page_controller.dart';

class EditPage extends GetView<EditPageController> {
  const EditPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: const Text('个人资料')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              children: [
                5.verticalSpace,
                _buildAvatarView(), //头像
                20.verticalSpace,
                AppBgView(
                  backgroundColor: COLOR.color_2D2D2D,
                  radius: 10.w,
                  padding: EdgeInsets.only(
                      top: 10.w, bottom: 10.w, left: 15.w, right: 20.w),
                  child: Obx(() => ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: controller.list.length,
                        itemBuilder: (context, index) {
                          final item = controller.list[index];
                          return _buildItemView(item);
                        },
                      )),
                ),
              ],
            ),
          ),
        ),
        AppBgView(
          height: 44.w,
          radius: 22.w,
          imagePath: AppImagePath.app_default_button_bg,
          margin: EdgeInsets.symmetric(horizontal: 15.w),
          text: '保存',
          textColor: COLOR.white,
          textSize: 15.w,
          onTap: () => controller.startSave(),
        ),
        50.verticalSpace,
      ],
    );
  }

  ///头像
  _buildAvatarView() {
    return Center(
      child: SizedBox(
        width: 65.w,
        height: 65.w,
        child: Stack(
          children: [
            Obx(() => ImageView(
                  src: controller.avatar.value,
                  width: 65.w,
                  height: 65.w,
                  borderRadius: BorderRadius.circular(33.w),
                  defaultPlace: AppImagePath.app_default_avatar,
                )),
            Positioned(
              right: 0,
              bottom: 0,
              child: ImageView(
                src: AppImagePath.mine_icon_edit,
                width: 17.w,
                height: 17.w,
              ),
            ),
          ],
        ),
      ).onOpaqueTap(() => controller.onClick('头像')),
    );
  }

  _buildItemView((String, String, bool, bool, bool) item) {
    if (item.$1 == '昵称') {
      controller.nickNameController.text = item.$2;
    }
    return SizedBox(
      height: 40.w,
      child: Row(
        children: [
          SizedBox(
              width: 90.w,
              child: TextView(
                text: item.$1,
                fontSize: 14.w,
                color: COLOR.white,
              )),
          10.horizontalSpace,
          Expanded(
            child: item.$3
                ? _buildTextView(item)
                : _buildInputView(
                    item.$1 == '昵称'
                        ? controller.nickNameController
                        : controller.personSignController,
                    item.$1 == '昵称' ? item.$2 : "请输入个性签名"),
          ),
        ],
      ),
    ).onOpaqueTap(() => controller.onClick(item.$1));
  }

  _buildTextView((String, String, bool, bool, bool) item) {
    return Row(
      children: [
        if (item.$4)
          TextView(
            text: item.$2,
            fontSize: 13.w,
            color: COLOR.color_8e8e93,
          ),
        const Spacer(),
        if (!item.$4)
          TextView(
            text: item.$2,
            fontSize: 14.w,
            color: item.$1 == "清除浏览缓存" ? COLOR.color_d439fe : COLOR.white,
          ),
        5.horizontalSpace,
        if (item.$5)
          Icon(Icons.arrow_forward_ios_sharp,
              color: COLOR.color_8e8e93, size: 16.w),
      ],
    );
  }

  _buildInputView(TextEditingController editingController, String hint) {
    return Row(
      children: [
        Expanded(
            child: TextField(
          controller: editingController,
          textAlign: TextAlign.left,
          style: TextStyle(
            fontSize: 13.w,
            color: COLOR.white,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              fontSize: 13.w,
              color: COLOR.color_8e8e93,
            ),
            border: InputBorder.none,
          ),
        )),
        5.horizontalSpace,
        Icon(Icons.arrow_forward_ios_sharp,
            color: COLOR.color_8e8e93, size: 16.w),
      ],
    );
  }
}
