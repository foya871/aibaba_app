import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/short_widget/video_base_cell.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../components/base_refresh/base_refresh_widget.dart';
import '../../../components/circle_image.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';

import '../home_insert_ad.dart';
import 'home_collection_detail_list_logic.dart';

///合集详情
class HomeCollectionDetailListPage extends StatefulWidget {
  @override
  State<HomeCollectionDetailListPage> createState() =>
      _HomeCollectionDetailListPageState();
}

class _HomeCollectionDetailListPageState
    extends State<HomeCollectionDetailListPage> {
  HomeCollectionDetailListLogic logic =
      Get.find<HomeCollectionDetailListLogic>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final collectionId = Get.arguments as int;
    logic.collectionId = collectionId;
    logic.bloggerCollectionDetails(collectionId: collectionId);
  }

  @override
  void dispose() {
    Get.delete<HomeCollectionDetailListLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ImageView(
                      src: logic.collectionItem.value!.collectionLogo,
                      height: 154.h,
                      width: 375.w,
                    ),
                    ImageView(
                      width: 375.w,
                      height: 154.h,
                      src: AppImagePath.home_collection_top_bg,
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 70.h),
                      child: _buildHeadView(),
                    ),
                    CommonAppbar(title: const Text("")),
                  ],
                ),
                Expanded(
                  child: BaseRefreshWidget(logic, child: _buildBody()),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              child: !logic.collectionItem.value!.isLock
                  ? _bottomBu().onTap(() {
                      logic.onTapGoldBuy();
                    }
                      // showToPayDialog(context,  discountPrice: widget.collectionItem.price, originPrice: widget.collectionItem.price, userBalance: null, toPayPrice: null)
                      )
                  : Container(),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildHeadView() => Row(
        children: [
          SizedBox(
            width: 15.w,
          ),
          ClipRRect(
              borderRadius: BorderRadius.circular(20.w), // 设置20.w的圆角
              child: ImageView(
                src: logic.collectionItem.value!.collectionLogo,
                height: 65.w,
                width: 65.w,
                defaultPlace: AppImagePath.app_default_avatar,
              )),
          SizedBox(
            width: 10.w,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  logic.collectionItem.value.collectionName,
                  style: TextStyle(fontSize: 18.w),
                ),
                SizedBox(height: 5.w),
                Row(
                  children: [
                    _buildHeadTextItem(
                        "价值", logic.collectionItem.value.totalPrice.toString()),
                    SizedBox(
                      width: 15.w,
                    ),
                    _buildHeadTextItem("付费视频",
                        logic.collectionItem.value.payVideoNum.toString()),
                    SizedBox(
                      width: 15.w,
                    ),
                    _buildHeadTextItem("VIP视频",
                        logic.collectionItem.value.vipVideoNum.toString()),
                  ],
                )
              ],
            ),
          ),
        ],
      );

  Widget _buildHeadTextItem(title, value) => Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13.0,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            width: 5.w,
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13.0,
              color: COLOR.color_d439fe,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );

  Widget _buildBody() => CustomScrollView(
        controller: ScrollController(),
        slivers: [_verticalList()],
      );
  final intervalNum2 =
      adHelper.getInsertIntervalWeight(AdApiType.ONE_COLUMN_WATERFALL_VERTICAL);

  Widget _verticalList() {
    return GetBuilder<HomeCollectionDetailListLogic>(builder: (logic) {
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
                  asp: logic.isList ? 355 / 200 : 162.w / 95.w,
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
          return VideoBaseCell.smallOnlyName(
            video: logic.pageController.itemList![index],
          );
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

  Widget _bottomBu() => Container(
        height: 44.0,
        margin: EdgeInsets.only(bottom: 15.0, left: 15.w, right: 15.w),
        padding: const EdgeInsets.symmetric(vertical: 11.5, horizontal: 110.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22.0),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF9E1DB8), Color(0xFF5D245C)],
          ),
        ),
        child: Center(
          child: Text(
            '${logic.collectionItem.value.price}UU 解锁全部影片',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
}
