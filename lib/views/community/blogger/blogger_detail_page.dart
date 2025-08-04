import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/circle_image.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:aibaba_app/views/community/blogger/blogger_detail_page_controller.dart';
import 'package:aibaba_app/views/community/list/community_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BloggerDetailPage extends GetView<BloggerDetailPageController> {
  const BloggerDetailPage({super.key});

  AppBar _buildAppBar() => CommonAppbar(
        backgroundColor: COLOR.transparent,
        elevation: 0,
        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back),
        //   color: COLOR.white,
        //   onPressed: () => Get.back(),
        // ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Flex(
        direction: Axis.vertical,
        children: <Widget>[
          Obx(() {
            return Column(
              children: <Widget>[
                Stack(
                  children: <Widget>[
                    SizedBox(
                      width: 70.w,
                      height: 80.w,
                    ),
                    CircleImage.network(
                      controller.userInfo.value.logo,
                      size: 70.w,
                    ),
                    if (controller.userInfo.value.userId != 0)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Image.asset(
                          controller.userInfo.value.attentionHe == true
                              ? AppImagePath.community_transparent
                              : AppImagePath.community_attention_no,
                          width: 55.w,
                          height: 24.w,
                        ).onOpaqueTap(() {
                          controller.bloggerAttention(
                              controller.userInfo.value.userId ?? 0,
                              controller.userInfo.value.attentionHe ?? false);
                        }),
                      ),
                  ],
                ),
                Text(
                  controller.userInfo.value.nickName ?? '',
                  style: TextStyle(
                    fontSize: 18.w,
                    color: COLOR.white,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ).marginOnly(top: 5.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        Text(
                          Utils.numFmt(controller.userInfo.value.dynNum ?? 0),
                          style: TextStyle(
                            color: COLOR.color_cea3ff,
                            fontSize: 18.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '作品',
                          style: TextStyle(
                            color: COLOR.color_8e8e93,
                            fontSize: 12.w,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        Text(
                          Utils.numFmt(
                              controller.userInfo.value.favoritesNum ?? 0),
                          style: TextStyle(
                            color: COLOR.color_cea3ff,
                            fontSize: 18.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '点赞',
                          style: TextStyle(
                            color: COLOR.color_8e8e93,
                            fontSize: 12.w,
                          ),
                        ),
                      ],
                    ).marginOnly(left: 40.w),
                    Column(
                      children: <Widget>[
                        Text(
                          Utils.numFmt(controller.userInfo.value.bu ?? 0),
                          style: TextStyle(
                            color: COLOR.color_cea3ff,
                            fontSize: 18.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '粉丝',
                          style: TextStyle(
                            color: COLOR.color_8e8e93,
                            fontSize: 12.w,
                          ),
                        ),
                      ],
                    ).marginOnly(left: 40.w),
                  ],
                ).marginOnly(top: 5.w),
              ],
            );
          }),
          Expanded(
            child: CommunityListPage(
              dataType: 11,
              userId: controller.userId.value,
              isUser: true,
            ).marginOnly(top: 15.w),
          ),
        ],
      ),
    );
  }
}
