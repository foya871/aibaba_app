import 'dart:ui';

import 'package:aibaba_app/routes/routes.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import '../../../components/ad/ad_enum.dart';
import '../../../components/ad_banner/classify_ads.dart';
import '../../../components/base_page/base_loading_widget.dart';
import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../services/user_service.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/utils.dart';
import '../../community/community_page_controller.dart';
import '../../home/home_insert_ad.dart';
import 'home_find_common_logic.dart';
import 'home_find_common_state.dart';

class HomeFindCommonPage extends StatefulWidget {
  final String index;

  const HomeFindCommonPage({super.key, required this.index});

  @override
  State<HomeFindCommonPage> createState() => _HomeFindCommonPageState();
}

class _HomeFindCommonPageState extends State<HomeFindCommonPage> {
  String get index => widget.index;

  HomeFindCommonLogic get logic => Get.find<HomeFindCommonLogic>(tag: index);

  HomeFindCommonState get state => logic.state;
  CommunityPageController controller = Get.find<CommunityPageController>();

  String get tag => index;

  @override
  void dispose() {
    Get.delete<HomeFindCommonLogic>(tag: index);
    super.dispose();
  }

  Widget _buildMask() => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
            alignment: Alignment.center,
            color: Colors.black.withValues(alpha: 0.3),
            child: Column(
              children: [
                Image.asset(
                  AppImagePath.home_home_find_dis_logo,
                  height: 382.h,
                ),
                Image.asset(
                  width: 164.w,
                  height: 37.w,
                  AppImagePath.home_open_vip,
                ).onTap(Get.toVip),
              ],
            )),
      );

  Widget _buildPageView() => Column(
        children: [
          _buildBody(),
          // Obx(
          //   () {
          //     final ok = Get.find<UserService>().isForbiddenVip;
          //     if (!ok) {
          //       return _buildMask();
          //     }
          //     return const SizedBox.shrink();
          //   },
          // ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: BaseRefreshWidget(logic, child: _buildBody()),
            )
          ],
        ),
        Obx(
          () {
            final ok = Get.find<UserService>().isVIP;
            if (!ok && index == "3") {
              return _buildMask();
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }

  Widget _buildBody() => CustomScrollView(
        controller: ScrollController(),
        slivers: [
          _buildTipsByType(int.parse(tag)),
          buildSelectList().sliver,
          SizedBox(
            height: 10.w,
          ).sliver,
          GetBuilder<HomeFindCommonLogic>(
              tag: tag,
              builder: (controller) {
                if (controller.request) {
                  return const Center(child: BaseLoadingWidget()).sliver;
                } else {
                  return _verticalList();
                }
              })
        ],
      );

  _buildTipsByType(int type) {
    ///0-普通视频 1-精选VIP视频 2-精选付费视频 3-至尊视频
    if (type == 1) {
      return _buildVipAd();
    } else if (type == 2) {
      return _buildVipAd2();
    } else if (type == 0) {
      return _buildVipAd3();
    } else if (type == 3) {
      return _buildVipAd4();
    }
  }

  _buildVipAd() {
    return Obx(() {
      final userService = Get.find<UserService>();
      return userService.isVIP
          ? Container(
              margin: EdgeInsets.fromLTRB(14.w, 0, 14.w, 0),
              padding: EdgeInsets.fromLTRB(15.w, 14.w, 15.w, 13.5.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF9E1DB8), Color(0xFF5D245C)],
                ),
              ),
              // 这里可以添加子组件
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "VIP限时特惠 畅享全场",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: COLOR.white, fontSize: 14.sp), // 使用自适应字体大小
                      ),
                      SizedBox(height: 5.h),
                      if (userService.isVIP == true)
                        Text(
                          "会员时长：${Utils.dateFormat(userService.user.expiredVip ?? "", precision: 'day')}",
                          style: TextStyle(color: COLOR.white, fontSize: 12.w),
                        ),
                      if (userService.isVIP == false)
                        Text(
                          "开通会员 畅享更多特权",
                          style: TextStyle(color: COLOR.white, fontSize: 12.w),
                        ),
                    ],
                  ),
                  Container(
                    height: 30,
                    padding: const EdgeInsets.fromLTRB(19, 6, 19, 5.5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Text(
                      '升级会员',
                      style: TextStyle(fontSize: 13, color: COLOR.white),
                      textAlign: TextAlign.center,
                    ),
                  ).onTap(Get.toVip)
                ],
              ),
            ).sliver
          : Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 15),
              padding: EdgeInsets.fromLTRB(15, 14, 15, 13.5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF9E1DB8), Color(0xFF5D245C)],
                ),
              ),
              // 这里可以添加子组件
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "VIP限时特惠 畅享全场",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: COLOR.white, fontSize: 14.sp), // 使用自适应字体大小
                      ),
                      SizedBox(height: 5.h),
                      if (userService.isVIP == true)
                        Text(
                          "会员时长：${Utils.dateFormat(userService.user.expiredVip ?? "", precision: 'day')}",
                          style: TextStyle(color: COLOR.white, fontSize: 12.w),
                        ),
                      if (userService.isVIP == false)
                        Text(
                          "开通会员 畅享更多特权",
                          style: TextStyle(color: COLOR.white, fontSize: 12.w),
                        ),
                    ],
                  ),
                  Container(
                    height: 30,
                    margin: const EdgeInsets.fromLTRB(76.5, 3.5, 0, 4),
                    padding: const EdgeInsets.fromLTRB(19, 6, 19, 5.5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Text(
                      '开通会员',
                      style: TextStyle(
                          fontSize: 13, color: COLOR.themeSelectedColor),
                      textAlign: TextAlign.center,
                    ),
                  ).onTap(Get.toVip)
                ],
              ),
            ).sliver;
    });
  }

  //金币
  _buildVipAd2() {
    return Obx(() {
      final userService = Get.find<UserService>();
      return Container(
        margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
        padding: EdgeInsets.fromLTRB(15, 14, 15, 13.5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF9E1DB8), Color(0xFF5D245C)],
          ),
        ),
        // 这里可以添加子组件
        child: Row(
          children: [
            Expanded(
                child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ImageView(
                  src: AppImagePath.home_home_find_coin,
                  width: 20.w,
                  height: 20.w,
                ),
                SizedBox(
                  width: 5.h,
                ),
                Text(
                  "UU余额：${userService.assets.gold ?? 0}",
                  style: const TextStyle(
                      color: COLOR.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
              ],
            )),
            Container(
              height: 30,
              margin: const EdgeInsets.fromLTRB(76.5, 3.5, 0, 4),
              padding: const EdgeInsets.fromLTRB(19, 6, 19, 5.5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Text(
                '金币充值',
                style: TextStyle(fontSize: 13, color: COLOR.themeSelectedColor),
                textAlign: TextAlign.center,
              ),
            ).onTap(Get.toWallet)
          ],
        ),
      ).sliver;
    });
  }

  //免费视频
  _buildVipAd3() {
    return Obx(() {
      final userService = Get.find<UserService>();
      var freeWatches = userService.user.freeWatches ?? 0;
      var watched = userService.user.watched ?? 0;
      return userService.isVIP
          ? Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
              padding: EdgeInsets.fromLTRB(15, 14, 15, 13.5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF9E1DB8), Color(0xFF5D245C)],
                ),
              ),
              // 这里可以添加子组件
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "VIP限时特惠 畅享全场",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: COLOR.white, fontSize: 14.sp), // 使用自适应字体大小
                      ),
                      SizedBox(height: 5.h),
                      if (userService.isVIP == true)
                        Text(
                          "会员时长：${Utils.dateFormat(userService.user.expiredVip ?? "", precision: 'day')}",
                          style: TextStyle(color: COLOR.white, fontSize: 12.w),
                        ),
                      if (userService.isVIP == false)
                        Text(
                          "开通会员 畅享更多特权",
                          style: TextStyle(color: COLOR.white, fontSize: 12.w),
                        ),
                    ],
                  ),
                  Container(
                    height: 30,
                    margin: const EdgeInsets.fromLTRB(76.5, 3.5, 0, 4),
                    padding: const EdgeInsets.fromLTRB(19, 6, 19, 5.5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Text(
                      '升级会员',
                      style: TextStyle(fontSize: 13, color: COLOR.white),
                      textAlign: TextAlign.center,
                    ),
                  ).onTap(Get.toVip)
                ],
              ),
            ).sliver
          : Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 15),
              padding: EdgeInsets.fromLTRB(15, 14, 15, 13.5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF9E1DB8), Color(0xFF5D245C)],
                ),
              ),
              // 这里可以添加子组件
              child: Row(
                children: [
                  Expanded(
                      child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "今日剩余免费观影次数：${(freeWatches - watched)}",
                        style: TextStyle(color: COLOR.white, fontSize: 14),
                      ),
                      SizedBox(
                        height: 5.h,
                      ),
                      const Text("开通会员 畅享更多特权",
                          style: TextStyle(color: COLOR.white, fontSize: 12)),
                    ],
                  )),
                  Container(
                    height: 30,
                    padding: const EdgeInsets.fromLTRB(19, 6, 19, 5.5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Text(
                      '开通会员',
                      style: TextStyle(
                          fontSize: 13, color: COLOR.themeSelectedColor),
                      textAlign: TextAlign.center,
                    ),
                  ).onTap(Get.toVip)
                ],
              ),
            ).sliver;
    });
  }

  //至尊
  _buildVipAd4() {
    return Obx(() {
      final userService = Get.find<UserService>();
      var freeWatches = userService.user.freeWatches ?? 0;
      var watched = userService.user.watched ?? 0;
      return userService.isVIP
          ? Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
              padding: const EdgeInsets.fromLTRB(15, 14, 15, 13.5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF9E1DB8), Color(0xFF5D245C)],
                ),
              ),
              // 这里可以添加子组件
              child: Row(
                children: [
                  Expanded(
                      child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "累计推荐视频资源共有:",
                            style:
                                TextStyle(color: COLOR.white, fontSize: 14.w),
                          ),
                          5.verticalSpaceFromWidth,
                          Text(
                            "${(logic.total)}部",
                            style:
                                TextStyle(color: COLOR.white, fontSize: 14.w),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 5.h,
                      ),
                      Text(
                          "会员时长:${Utils.dateFormat(userService.user.expiredVip ?? "", precision: 'day')}",
                          style: TextStyle(color: COLOR.white, fontSize: 12.w)),
                    ],
                  )),
                  Container(
                    height: 30,
                    margin: const EdgeInsets.fromLTRB(0.5, 3.5, 0, 4),
                    padding: const EdgeInsets.fromLTRB(19, 6, 19, 5.5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Text(
                      '升级会员',
                      style: TextStyle(fontSize: 13, color: COLOR.white),
                      textAlign: TextAlign.center,
                    ),
                  ).onTap(Get.toVip)
                ],
              ),
            ).sliver
          : Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
              padding: EdgeInsets.fromLTRB(15, 14, 15, 13.5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF9E1DB8), Color(0xFF5D245C)],
                ),
              ),
              // 这里可以添加子组件
              child: Row(
                children: [
                  Expanded(
                      child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "累计推荐视频资源共有",
                            style: TextStyle(color: COLOR.white, fontSize: 16),
                          ),
                          5.verticalSpaceFromWidth,
                          Text(
                            "${(logic.total)}部",
                            style:
                                TextStyle(color: COLOR.white, fontSize: 16.w),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 5.h,
                      ),
                      const Text("资源来之不易，仅开放给至尊会员",
                          style: TextStyle(color: COLOR.white, fontSize: 12)),
                    ],
                  )),
                  Container(
                    height: 30,
                    margin: const EdgeInsets.fromLTRB(0.5, 3.5, 0, 4),
                    padding: const EdgeInsets.fromLTRB(19, 6, 19, 5.5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Text(
                      '开通会员',
                      style: TextStyle(
                          fontSize: 13, color: COLOR.themeSelectedColor),
                      textAlign: TextAlign.center,
                    ),
                  ).onTap(Get.toVip)
                ],
              ),
            ).sliver;
    });
  }

  Widget _verticalList() {
    return GetBuilder<HomeFindCommonLogic>(
        tag: tag,
        builder: (logic) {
          final arr = logic.pageController.itemList ?? [];
          if (arr.isEmpty) return const NoData().sliver;
          return SliverGrid.builder(
            itemCount: arr.length,
            itemBuilder: (ctx, index) {
              if (logic.pageController.itemList![index].isVideAdMark) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HomeInsertAd(
                      adress: logic.isList
                          ? AdApiType.ONE_COLUMN_WATERFALL_VERTICAL
                          : AdApiType.ONE_COLUMN_WATERFALL_VERTICAL,
                      height: logic.isList ? 160.w : 91.w,
                      asp: logic.isList ? 332.0 / 200 : 162.w / 91.w,
                    ),
                    8.verticalSpaceFromWidth,
                    TextView(
                      text: '广告',
                      color: Colors.white,
                      fontSize: 13.w,
                    ),
                  ],
                );
              }
              return logic.isList
                  ? VideoBaseCell.bigVerticalOnlyName(
                      video: logic.pageController.itemList![index],
                      showTopLeftBanner: false,
                      showTopRightBanner: false,
                    )
                  : VideoBaseCell.smallOnlyName(
                      video: logic.pageController.itemList![index]);
            },
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: logic.isList ? 1 : 2,
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 8.w,
              childAspectRatio: logic.isList ? 1.5 : 1.35,
            ),
          );
        }).sliverPaddingHorizontal(14.w);
  }

  Widget buildCategoryItem(String icon, String title) {
    return Column(
      children: [
        ImageView(
          src: icon,
          width: 54.r,
        ),
        6.verticalSpace,
        Text(
          title,
          style: TextStyle(fontSize: 13.sp, color: COLOR.white),
        ),
      ],
    ).onTap(() {});
  }

  Widget buildSelectList() {
    return GetBuilder<HomeFindCommonLogic>(
        tag: tag,
        id: "buildSelectBtn",
        builder: (context) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildSelectBtn(state.list1, state.index1),
                Container(
                  margin: EdgeInsets.only(top: 8.w),
                  child: Row(
                    children: [
                      GetBuilder<HomeFindCommonLogic>(
                          tag: tag,
                          builder: (controller) {
                            return ImageView(
                              src: !logic.isList
                                  ? AppImagePath.home_home_list_icon
                                  : AppImagePath.home_home_more_icon,
                              width: 14.w,
                              height: 14.w,
                            );
                          })
                    ],
                  ).onOpaqueTap(() {
                    logic.switchBtn();
                  }),
                )
              ],
            ),
          );
        });
  }

  buildSelectBtn(List<String> list, int index) {
    return Container(
      width: 0.8.sw,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        controller: ScrollController(),
        child: Container(
          padding: EdgeInsets.only(top: 8.w),
          child: Row(
            children: list
                .map((e) => GestureDetector(
                      onTap: () {
                        logic.setListIndex(list, list.indexOf(e));
                      },
                      child: Container(
                        height: 22.w,
                        alignment: Alignment.center,
                        child: Row(
                          children: [
                            Text(
                              e,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 14.w,
                                  fontWeight: index == list.indexOf(e)
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: index == list.indexOf(e)
                                      ? COLOR.color_d439fe
                                      : COLOR.color_666666.withAlpha(180)),
                            ),
                            SizedBox(
                              width: 16.w,
                            ),
                          ],
                        ),
                      ),
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }
}
