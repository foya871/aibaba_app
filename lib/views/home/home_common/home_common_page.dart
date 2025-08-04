import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_info_model.dart';
import '../../../components/ad_banner/ad_banner.dart';
import '../../../components/base_page/base_loading_widget.dart';
import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/classify/classify_models.dart';
import '../../../model/zoneinfomodel.dart';
import '../../../utils/ad_jump.dart';
import '../../../utils/color.dart';
import '../../community/community_page_controller.dart';
import '../home_insert_ad.dart';
import 'home_common_logic.dart';
import 'home_common_state.dart';

///首页视频tab page
class HomeCommonPage extends StatefulWidget {
  final ClassifyModel model;

  const HomeCommonPage({super.key, required this.model});

  @override
  State<HomeCommonPage> createState() => _HomeCommonPageState();
}

class _HomeCommonPageState extends State<HomeCommonPage> {
  ClassifyModel get model => widget.model;

  HomeCommonLogic get logic =>
      Get.find<HomeCommonLogic>(tag: model.classifyTitle);

  HomeCommonState get state => logic.state;
  CommunityPageController controller = Get.find<CommunityPageController>();

  String get tag => model.classifyTitle;

  @override
  void dispose() {
    Get.delete<HomeCommonLogic>(tag: model.classifyTitle);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: BaseRefreshWidget(logic, child: _buildBody()),
        )
      ],
    );
  }

  Widget _buildBody() => CustomScrollView(
        controller: ScrollController(),
        slivers: [
          Container(
            color: const Color(0xff2d2d2d),
            padding: const EdgeInsets.only(bottom: 10),
            child: AdBanner.index(),
          ).sliver,

          10.verticalSpaceFromWidth.sliver,
          // _verticalClassList(),
          // const TextAd(
          //   address: AdApiType.COMMUNITY_WORD_INSERT,
          // ).marginOnly(left: 14.w, right: 14.w).sliver,
          // 6.verticalSpaceFromWidth.sliver,
          _verticalClassList2(),
          12.verticalSpaceFromWidth.sliver,
          buildSelectList().sliver,
          7.5.verticalSpaceFromWidth.sliver,
          GetBuilder<HomeCommonLogic>(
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

  // _buildAd() {
  //   return Obx(() {
  //     return controller.ads.isNotEmpty
  //         ? CommunityAd(ads: controller.ads)
  //             .marginOnly(left: 14.w, right: 14.w)
  //             .sliver
  //         : const SizedBox.shrink().sliver;
  //   });
  // }

  //专题
  Widget _verticalClassList2() {
    return GetBuilder<HomeCommonLogic>(
        tag: tag,
        builder: (logic) {
          // 空安全校验：确保logic不为null
          if (logic == null) {
            return const SliverToBoxAdapter(child: SizedBox()); // 空逻辑时返回空组件
          }

          return SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            // 使用SliverPadding替代扩展方法
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 6.w,
                crossAxisSpacing: 6.w,
                childAspectRatio: 2.3, // 建议添加子项宽高比，避免布局异常
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) =>
                    buildVideoTag2(logic, i, zone: logic!.tagList2[i]),
                childCount: logic!.tagList2.length, // 空安全校验后可安全使用!
              ),
            ),
          );
        });
  }

  Widget buildVideoTag2(HomeCommonLogic logic, int index,
      {required ZoneInfoModel zone}) {
    return Container(
      width: 78.w,
      decoration: BoxDecoration(
          color: logic.selectIndex == index
              ? Color(0xff2d2d2d)
              : Color(0xff2d2d2d),
          borderRadius: BorderRadius.all(Radius.circular(4.w))),
      alignment: Alignment.center,
      child: Text(
        zone.zoneTitle,
        style: TextStyle(
          color: zone.isAd ? Color(0xffcea3ff) : Colors.white,
          fontSize: 13.w,
        ),
      ),
    ).onOpaqueTap(() {
      AdInfoModel? ad;
      if (index < logic.adListJump.length) {
        ad = logic.adListJump[index];
      }
      zone.isAd && ad != null ? kAdjump(ad) : logic.setSelectIndext2(index);
    });
  }

  Widget _verticalList() {
    return GetBuilder<HomeCommonLogic>(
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
                      height: logic.isList ? 160.w : 90.w,
                      asp: logic.isList ? 332.0 / 200 : 160.w / 90.w,
                    ),
                    7.verticalSpaceFromWidth,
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
              childAspectRatio: logic.isList ? 355 / 248 : 174 / 125,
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
    return GetBuilder<HomeCommonLogic>(
        tag: tag,
        id: "buildSelectBtn",
        builder: (context) {
          return Container(
              margin: EdgeInsets.only(top: 8.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: buildSelectBtn(state.list1, state.index1)),
                  ImageView(
                    src: logic.isList
                        ? AppImagePath.home_home_list_icon
                        : AppImagePath.home_home_more_icon,
                    width: 15.w,
                    height: 15.w,
                  ).onOpaqueTap(() {
                    logic.switchBtn();
                  }),
                ],
              )).marginHorizontal(12.w);
        });
  }

  buildSelectBtn(List<String> list, int index) {
    return SizedBox(
      width: 0.8.sw,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        controller: ScrollController(),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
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
                          29.horizontalSpace,
                        ],
                      ),
                    ),
                  ))
              .toList(),
        ),
      ),
    );
  }
}
