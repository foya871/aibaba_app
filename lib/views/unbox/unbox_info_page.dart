import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/easy_toast.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/unbox/unbox_history_record_page.dart';
import 'package:aibaba_app/views/unbox/unbox_info_page_controller.dart';
import 'package:aibaba_app/views/unbox/unbox_search_result_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class UnboxInfoPage extends GetView<UnboxInfoPageController> {
  const UnboxInfoPage({super.key});

  AppBar _buildAppBar() => CommonAppbar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.white),
        backgroundColor: COLOR.transparent,
        title: Text(
          '暗网查档',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 18.w,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              '历史记录',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 15.w,
              ),
            ).onOpaqueTap(() {
              Navigator.push(
                Get.context!,
                MaterialPageRoute(
                  builder: (context) => const UnboxHistoryRecordPage(),
                ),
              );
            }),
          ),
        ],
      );

  _buildHead() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: double.infinity,
          height: 40.w,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImagePath.unbox_unbox_icon01),
              fit: BoxFit.fill,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              RichText(
                text: TextSpan(
                  children: <InlineSpan>[
                    TextSpan(
                      text: '当前剩余免费查询次数：',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 14.w,
                      ),
                    ),
                    TextSpan(
                      text: '${controller.user.archiveNum ?? 0}',
                      style: TextStyle(
                        color: COLOR.color_d439fe,
                        fontSize: 14.w,
                      ),
                    ),
                  ],
                ),
              ).marginOnly(left: 10.w),
              Image.asset(
                AppImagePath.unbox_unbox_icon02,
                width: 100.w,
                height: 40.w,
              ).onOpaqueTap(() {
                Get.toVip();
              }),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '请输入你要查询的方向',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              children: <Widget>[
                Expanded(
                  child: Container(
                    width: 173.w,
                    height: 38.w,
                    decoration: BoxDecoration(
                      color: COLOR.color_2D2D2D,
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    child: Center(
                      child: Text(
                        '身份证查询',
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 14.w,
                        ),
                      ),
                    ),
                  ).onOpaqueTap(() {
                    controller.defaultText.value = '请输入身份证号';
                    searchDialog('identity');
                  }),
                ),
                Expanded(
                  child: Container(
                    width: 173.w,
                    height: 38.w,
                    decoration: BoxDecoration(
                      color: COLOR.color_2D2D2D,
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    child: Center(
                      child: Text(
                        '手机号查询',
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 14.w,
                        ),
                      ),
                    ),
                  ).marginOnly(left: 8.w).onOpaqueTap(() {
                    controller.defaultText.value = '请输入手机号';
                    searchDialog('phone');
                  }),
                ),
              ],
            ).marginOnly(top: 5.w),
            Row(
              children: <Widget>[
                Expanded(
                  child: Container(
                    width: 173.w,
                    height: 38.w,
                    decoration: BoxDecoration(
                      color: COLOR.color_2D2D2D,
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    child: Center(
                      child: Text(
                        'QQ号查询',
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 14.w,
                        ),
                      ),
                    ),
                  ).onOpaqueTap(() {
                    controller.defaultText.value = '请输入QQ号';
                    searchDialog('qq');
                  }),
                ),
                Expanded(
                  child: Container(
                    width: 173.w,
                    height: 38.w,
                    decoration: BoxDecoration(
                      color: COLOR.color_2D2D2D,
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    child: Center(
                      child: Text(
                        '微博账号查询',
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 14.w,
                        ),
                      ),
                    ),
                  ).marginOnly(left: 8.w).onOpaqueTap(() {
                    controller.defaultText.value = '请输入微博账号';
                    searchDialog('weibo');
                  }),
                ),
              ],
            ).marginOnly(top: 9.w),
          ],
        ).marginOnly(top: 8.w),
        Text(
          '查询结果',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 15.w,
            fontWeight: FontWeight.w500,
          ),
        ).marginOnly(top: 15.w, bottom: 5.w),
      ],
    ).marginOnly(left: 10.w, top: 10.w, right: 10.w).sliver;
  }

  _buildInput() {
    return Container(
      width: 235.w,
      height: 40.w,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: COLOR.white_10,
        borderRadius: BorderRadius.circular(10.w),
      ),
      child: TextField(
        focusNode: controller.focusNode,
        controller: controller.commTextController,
        maxLines: 1,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.white,
          fontSize: 14.w,
        ),
        decoration: InputDecoration(
            contentPadding: EdgeInsets.only(bottom: 10.w),
            hintText: controller.defaultText.value,
            hintStyle: TextStyle(
              color: COLOR.color_8e8e93,
              fontSize: 14.w,
            ),
            enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
            focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
      ),
    ).marginOnly(left: 15.w, top: 15.w, right: 15.w);
  }

  Future searchDialog(String type) {
    controller.commTextController.text = '';
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset(
                AppImagePath.community_dialog_close,
                width: 30.w,
                height: 30.w,
              ).marginOnly(bottom: 10.w).onOpaqueTap(() {
                Navigator.pop(context);
              }),
              Container(
                width: 265.w,
                height: 188.w,
                decoration: BoxDecoration(
                  color: COLOR.color_2D2D2D,
                  borderRadius: BorderRadius.circular(10.w),
                ),
                child: Column(
                  children: <Widget>[
                    Text(
                      '请输入要查询的信息',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 18.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).marginOnly(top: 10.w),
                    Divider(
                      color: COLOR.color_1F1F1F,
                      thickness: 1.w,
                      height: 0.w,
                    ).marginOnly(top: 10.w),
                    _buildInput(),
                    Container(
                      width: 163.w,
                      height: 40.w,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image:
                              AssetImage(AppImagePath.community_unlock_btn02),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          controller.user.archiveNum! > 0
                              ? '消耗一次查询次数'
                              : '10金币查询一次',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 15.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ).onOpaqueTap(() async {
                          if (controller.commTextController.text.isEmpty) {
                            EasyToast.show('请输入查询信息');
                            return;
                          }

                          Navigator.pop(context);
                          var code = await controller.userArchive(type);
                          if (code == 1019) {
                            chargeDialog();
                          }
                        }),
                      ),
                    ).marginOnly(top: 15.w),
                    Text(
                      controller.user.archiveNum! > 0
                          ? '剩余可查询次数: ${controller.user.archiveNum}'
                          : '剩余可用金币数量: ${controller.assets.gold}',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 13.w,
                      ),
                    ).marginOnly(top: 5.w),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future chargeDialog() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Image.asset(
                AppImagePath.community_dialog_close,
                width: 30.w,
                height: 30.w,
              ).marginOnly(bottom: 10.w).onOpaqueTap(() {
                Navigator.pop(context);
              }),
              Container(
                width: 265.w,
                height: 140.w,
                decoration: BoxDecoration(
                  color: COLOR.color_2D2D2D,
                  borderRadius: BorderRadius.circular(10.w),
                ),
                child: Column(
                  children: <Widget>[
                    Text(
                      '购买失败',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 18.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).marginOnly(top: 10.w),
                    Text(
                      '金币不足暂时无法购买',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 15.w,
                      ),
                    ).marginOnly(top: 20.w),
                    Container(
                      width: 163.w,
                      height: 40.w,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            AppImagePath.community_unlock_btn02,
                          ),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '金币充值',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 15.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ).marginOnly(top: 15.w).onOpaqueTap(() {
                      Get.toWallet();
                    }),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            _buildHead(),
          ];
        },
        body: UnboxSearchResultPage(),
      ),
    );
  }
}
