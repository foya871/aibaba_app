import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/image_upload/image_upload.dart';
import 'package:aibaba_app/components/video_upload/video_upload.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/community/release/community_release_page_controller.dart';
import 'package:aibaba_app/views/community/topic/topic_select_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityReleasePage extends GetView<CommunityReleasePageController> {
  const CommunityReleasePage({super.key});

  AppBar _buildAppBar() {
    return CommonAppbar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      backgroundColor: COLOR.transparent,
      centerTitle: true,
      title: Text(
        '发布帖子',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 18.w,
        ),
      ),
    );
  }

  _buildTitle() {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '* ',
              style: TextStyle(
                color: COLOR.color_d439fe,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '帖子标题',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        Container(
          width: double.infinity,
          height: 35.w,
          decoration: BoxDecoration(
            color: COLOR.color_2D2D2D,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: TextField(
            focusNode: controller.titleFocusNode,
            controller: controller.titleEditingController,
            maxLines: null,
            maxLength: 25,
            keyboardType: TextInputType.multiline,
            style: TextStyle(
              color: COLOR.white,
              fontSize: 13.w,
            ),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 10.w, bottom: 12.w),
              hintText: '请输入标题',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 13.w,
              ),
              border: InputBorder.none,
            ),
          ),
        ).marginOnly(top: 5.w),
      ],
    ).marginOnly(left: 10.w, top: 10.w, right: 10.w).sliver;
  }

  _buildTopic() {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '* ',
              style: TextStyle(
                color: COLOR.color_d439fe,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '选择话题',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '（最多选择3个话题）',
              style: TextStyle(
                color: COLOR.color_7B808E,
                fontSize: 11.w,
              ),
            ),
          ],
        ),
        Container(
          width: double.infinity,
          height: 35.w,
          decoration: BoxDecoration(
            color: COLOR.color_2D2D2D,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Obx(() {
                return controller.topics.isNotEmpty
                    ? Wrap(
                        spacing: 20.w,
                        runSpacing: 0.w,
                        children: controller.topics.map((e) {
                          return Text(
                            '#${e.name}',
                            style: TextStyle(
                              color: COLOR.color_cea3ff,
                              fontSize: 13.w,
                            ),
                          );
                        }).toList(),
                      )
                    : Text(
                        '#',
                        style: TextStyle(
                          color: COLOR.color_8e8e93,
                          fontSize: 13.w,
                        ),
                      );
              }),
              Image.asset(
                AppImagePath.community_arrow,
                width: 12.w,
                height: 12.w,
              ),
            ],
          ).marginOnly(left: 10.w, right: 10.w),
        ).marginOnly(top: 5.w).onOpaqueTap(() {
          Navigator.push(
            Get.context!,
            MaterialPageRoute(
              builder: (context) => TopicSelectPage(
                success: (list) {
                  controller.addTopic(list);
                },
              ),
            ),
          );
        }),
      ],
    ).marginOnly(left: 10.w, top: 15.w, right: 10.w).sliver;
  }

  _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '文案内容',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          width: double.infinity,
          height: 200.w,
          decoration: BoxDecoration(
            color: COLOR.color_2D2D2D,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: TextField(
            focusNode: controller.focusNode,
            controller: controller.contentEditingController,
            maxLines: null,
            maxLength: 200,
            keyboardType: TextInputType.multiline,
            style: TextStyle(
              color: COLOR.white,
              fontSize: 13.w,
            ),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.all(10.w),
              hintText: '请输入内容',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 13.w,
              ),
              border: InputBorder.none,
            ),
          ),
        ).marginOnly(top: 5.w),
      ],
    ).marginOnly(left: 10.w, top: 15.w, right: 10.w).sliver;
  }

  _buildImage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Text(
              '* ',
              style: TextStyle(
                color: COLOR.color_d439fe,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '选择图片',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '（最多上传9张）',
              style: TextStyle(
                color: COLOR.color_7B808E,
                fontSize: 11.w,
              ),
            ),
          ],
        ),
        ImageUpload(
          success: (v) {
            controller.addImages(v);
          },
        ).marginOnly(top: 5.w),
      ],
    ).marginOnly(left: 10.w, top: 15.w, right: 10.w).sliver;
  }

  _buildVideo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Text(
              '选择视频',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '（最多选择1个视频）',
              style: TextStyle(
                color: COLOR.color_7B808E,
                fontSize: 11.w,
              ),
            ),
          ],
        ),
        VideoUpload(
          success: (v) {
            controller.addVideo(v);
          },
        ).marginOnly(top: 5.w),
      ],
    ).marginOnly(left: 10.w, top: 15.w, right: 10.w).sliver;
  }

  _buildVideoImage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Text(
              '选择封面',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '（最多选择1张封面）',
              style: TextStyle(
                color: COLOR.color_7B808E,
                fontSize: 11.w,
              ),
            ),
          ],
        ),
        ImageUpload(
          limit: 1,
          success: (v) {
            controller.addVideoImage(v);
          },
        ).marginOnly(top: 5.w),
      ],
    ).marginOnly(left: 10.w, top: 15.w, right: 10.w, bottom: 80.w).sliver;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: _buildAppBar(),
      body: Flex(
        direction: Axis.vertical,
        children: <Widget>[
          Expanded(
            child: CustomScrollView(
              slivers: <Widget>[
                _buildTitle(),
                _buildTopic(),
                _buildContent(),
                _buildImage(),
                _buildVideo(),
                _buildVideoImage(),
              ],
            ),
          ),
          Obx(() {
            return Image.asset(
              controller.isSubmit.value == true
                  ? AppImagePath.community_release_submit
                  : AppImagePath.community_release_submit_no,
              width: double.infinity,
              height: 45.w,
            )
                .marginOnly(
                    left: 10.w, bottom: kIsWeb ? 20.w : 15.w, right: 10.w)
                .onOpaqueTap(
              () async {
                if (controller.isSubmit.value == true) {
                  controller.release();
                }
              },
            );
          }),
        ],
      ),
    ).onOpaqueTap(() {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }
}
