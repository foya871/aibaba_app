import 'package:aibaba_app/components/ad_banner/ad_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/short_widget/video_base_collection_cell.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/classify/classify_models.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import '../../community/community_page_controller.dart';
import '../home_collection_list/home_collection_list_page.dart';
import '../home_controller.dart';
import '../home_insert_ad.dart';
import 'home_collection_logic.dart';
import 'home_collection_state.dart';

///首页合集分类page
class HomeCollectionPage extends StatefulWidget {
  final ClassifyModel? model;
  final HomePageController? controller;

  const HomeCollectionPage({Key? key, this.model, this.controller})
      : super(key: key);

  @override
  State<HomeCollectionPage> createState() => _HomeNonagePageState();
}

class _HomeNonagePageState extends State<HomeCollectionPage> {
  final HomeCollectionLogic logic = Get.put(HomeCollectionLogic());
  final HomeCollectionState state = Get.find<HomeCollectionLogic>().state;
  CommunityPageController controller = Get.find<CommunityPageController>();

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
          _buildBlogger(),
          buildSelectList(state, logic).sliver,
          12.verticalSpaceFromWidth.sliver,
          _verticalList(),
        ],
      );

  _buildBlogger() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            ImageView(
              src: AppImagePath.home_home_recommend_logo,
              width: 14.w,
              height: 14.w,
            ),
            SizedBox(
              width: 5.w,
            ),
            Text(
              '每周推荐',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Spacer(),
            Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              child: Row(
                children: <Widget>[
                  Text(
                    '往期推荐',
                    style: TextStyle(
                      color: COLOR.color_999999,
                      fontSize: 13.w,
                    ),
                  ),
                  Image.asset(
                    AppImagePath.community_arrow,
                    width: 10.w,
                    height: 10.w,
                  ),
                ],
              ).onOpaqueTap(() {
                Navigator.push(
                  Get.context!,
                  MaterialPageRoute(
                    builder: (context) => const HomeCollectionListPage(),
                  ),
                );
              }),
            ),
          ],
        ),
        GetBuilder<HomeCollectionLogic>(builder: (controller) {
          if (logic.pageRecommendDataController.itemList == null) {
            return Container();
          }
          return SizedBox(
            height: 122.w,
            child: ListView.builder(
              padding: EdgeInsets.only(top: 10.w),
              scrollDirection: Axis.horizontal,
              itemCount: logic.pageRecommendDataController.itemList!.length > 5
                  ? 5
                  : logic.pageRecommendDataController.itemList!.length,
              itemBuilder: (context, index) {
                var collecton =
                    logic.pageRecommendDataController.itemList![index];
                return Column(
                  children: <Widget>[
                    ClipRRect(
                        borderRadius: BorderRadius.circular(20.w), // 设置20.w的圆角
                        child: ImageView(
                          src: collecton.collectionLogo!,
                          width: 65,
                          height: 65,
                          defaultPlace: AppImagePath.app_default_avatar,
                        )),
                    Container(
                      width: 65.w,
                      child: Text(
                        maxLines: 2,
                        collecton.collectionName ?? '',
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 13.w,
                          fontWeight: FontWeight.w500,
                        ),
                      ).marginOnly(top: 6.w),
                    )
                  ],
                ).marginOnly(right: 14.w).onOpaqueTap(() {
                  // Get.toBloggerDetail(userId: collecton.userId ?? 0);
                  Get.toNamed(Routes.collection,
                      arguments: collecton.collectionId);
                });
              },
            ),
          );
        }),
      ],
    ).marginOnly(left: 14.w, top: 20.w).sliver;
  }

  final intervalNum2 =
      adHelper.getInsertIntervalWeight(AdApiType.ONE_COLUMN_WATERFALL_VERTICAL);

  Widget _verticalList() {
    return GetBuilder<HomeCollectionLogic>(builder: (logic) {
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
                  asp: logic.isList ? 355 / 200 : 162.w / 90.w,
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
              ? VideoBaseCollectionCell.big(
                  video: logic.pageController.itemList![index])
              : VideoBaseCollectionCell.smallOnlyName(
                  video: logic.pageController.itemList![index]);
        },
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: logic.isList ? 1 : 2,
          mainAxisSpacing: logic.isList ? 15.w : 10,
          crossAxisSpacing: 8.w,
          childAspectRatio: logic.isList ? 355 / 230 : 174 / 130,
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

  Widget buildSelectList(HomeCollectionState state, HomeCollectionLogic logic) {
    return GetBuilder<HomeCollectionLogic>(
        id: "buildSelectBtn",
        builder: (context) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildSelectBtn(state.list1, state.index1, logic),
                Container(
                  margin: EdgeInsets.only(top: 8.w),
                  child: Row(
                    children: [
                      GetBuilder<HomeCollectionLogic>(builder: (controller) {
                        return ImageView(
                          src: logic.isList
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

  buildSelectBtn(List<String> list, int index, HomeCollectionLogic logic) {
    return Container(
      width: 0.7.sw,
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
