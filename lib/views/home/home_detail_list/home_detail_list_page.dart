import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import '../../../components/ad/ad_enum.dart';
import '../../../components/ad_banner/classify_ads.dart';
import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/video_base_model.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../home_collection_list/home_collection_list_state.dart';
import '../home_insert_ad.dart';
import 'home_detail_list_logic.dart';
import 'home_detail_list_state.dart';

///首页标签
class HomeDetailListPage extends StatefulWidget {
  const HomeDetailListPage({Key? key}) : super(key: key);

  @override
  State<HomeDetailListPage> createState() => _HomeDetailListPageState();
}

class _HomeDetailListPageState extends State<HomeDetailListPage> {
  final HomeDetailListLogic logic = Get.put(HomeDetailListLogic());
  final HomeDetailListState state = Get.find<HomeDetailListLogic>().state;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<HomeDetailListLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: Obx(() => Text(logic.title.value))),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
          5.verticalSpaceFromWidth.sliver,
          buildSelectList().sliver,
          12.verticalSpaceFromWidth.sliver,
          _verticalList(),
        ],
      );

  Widget _verticalList() {
    return GetBuilder<HomeDetailListLogic>(builder: (logic) {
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
          childAspectRatio: logic.isList ? 355 / 248 : 174 / 125,
        ),
      );
    }).sliverPaddingHorizontal(14.w);
  }

  Widget buildSelectList() {
    return GetBuilder<HomeDetailListLogic>(
        id: "buildSelectBtn",
        builder: (context) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildSelectBtn(state.list1, state.index1),
                Row(
                  children: [
                    GetBuilder<HomeDetailListLogic>(builder: (controller) {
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
                })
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
