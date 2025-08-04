import 'package:aibaba_app/components/ad/ad_utils.dart';
import 'package:aibaba_app/components/ad_banner/ad_banner.dart';
import 'package:aibaba_app/utils/logger.dart';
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
import '../../../components/short_widget/video_base_cell.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';

import '../home_insert_ad.dart';
import 'home_recommend_logic.dart';
import 'home_recommend_state.dart';

///推荐列表
class HomeRecommendPage extends StatefulWidget {
  const HomeRecommendPage({Key? key}) : super(key: key);

  @override
  State<HomeRecommendPage> createState() => _HomeCollectionListPageState();
}

class _HomeCollectionListPageState extends State<HomeRecommendPage> {
  final HomeRecommendLogic logic = Get.put(HomeRecommendLogic());
  final HomeRecommendState state = Get.find<HomeRecommendLogic>().state;

  @override
  void dispose() {
    Get.delete<HomeRecommendLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            child: BaseRefreshWidget(logic, child: _buildBody()),
          )
        ],
      ),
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
          _verticalList()
        ],
      );

  Widget _verticalList() {
    return GetBuilder<HomeRecommendLogic>(builder: (controller) {
      final itemList = logic.pageController.itemList;

      if (itemList == null || itemList.isEmpty) {
        return SliverToBoxAdapter(
          child: Container(
            height: 200,
            alignment: Alignment.center,
            child: const Text(
              '暂无推荐内容',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        );
      }

      return SliverList(
        delegate: SliverChildBuilderDelegate(
          (BuildContext context, int sectionIndex) {
            final section = itemList[sectionIndex];
            final videoList = section.videoList;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 15.w, bottom: 10.w),
                  child: Row(
                    children: [
                      ImageView(
                        src: AppImagePath.home_home_recommend_logo,
                        width: 14.w,
                        height: 14.w,
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      Text(
                        '${section.dateStr}推荐',
                        style: TextStyle(
                          fontSize: 15.w,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 130.0.w * (((videoList.length + 1) ~/ 2)),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    // padding: EdgeInsets.symmetric(horizontal: 14.w),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10.w,
                      crossAxisSpacing: 7.w,
                      childAspectRatio: 174 / 125,
                    ),
                    itemCount: videoList.length,
                    itemBuilder: (BuildContext gridContext, int videoIndex) {
                      if (videoIndex == videoList.length - 1) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HomeInsertAd(
                              adress: logic.isList
                                  ? AdApiType.ONE_COLUMN_WATERFALL_VERTICAL
                                  : AdApiType.ONE_COLUMN_WATERFALL_VERTICAL,
                              height: logic.isList ? 160.w : 90.w,
                              asp: logic.isList ? 355 / 200 : 160.w / 90.w,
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
                      return VideoBaseCell.smallOnlyName(
                        video: videoList[videoIndex],
                      );
                    },
                  ),
                ),
              ],
            );
          },
          childCount: itemList.length,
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
}
