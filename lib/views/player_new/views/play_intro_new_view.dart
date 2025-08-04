import 'dart:math';

import 'package:aibaba_app/components/ad_banner/ad_banner_video.dart';
import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/components/short_widget/video_base_or_ad_cell.dart';
import 'package:aibaba_app/model/video_base_model.dart';
import 'package:aibaba_app/utils/extension.dart';
import 'package:aibaba_app/views/player_new/helper/enums.dart';
import 'package:aibaba_app/views/player_new/helper/ext.dart';
import 'package:aibaba_app/views/player_new/views/video_progress_download_new_button.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/assets/styles.dart';
import 'package:aibaba_app/components/easy_button.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/short_widget/video_base_cell.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/video/video_detail_model.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../controllers/video_play_new_controller.dart';
import 'choose_serial_videos_view.dart';

class PlayIntroNewView extends StatelessWidget {
  final VideoPlayNewController vc;

  bool get _guessLike => vc.guessLikeItems.value.isNotEmpty;

  VideoDetail get _video => vc.video.value;

  const PlayIntroNewView({super.key, required this.vc});

  Widget _buildItem({
    required String icon,
    required String num,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(icon, width: 16.w, height: 16.w),
          5.horizontalSpace,
          TextView(
            text: num,
            color: COLOR.color_8e8e93,
            fontSize: 13.w,
          )
        ],
      ).onTap(() => onTap?.call()),
    );
  }

  ///标签
  Widget _buildTopTags() {
    return SizedBox(
      height: 27.w,
      child: ListView.builder(
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        itemCount: _video.tagTitles!.length,
        itemBuilder: (BuildContext context, int index) {
          var item = _video.tagTitles![index];
          return Container(
              decoration: BoxDecoration(
                  color: COLOR.color_2D2D2D,
                  borderRadius: BorderRadius.circular(5.w)),
              margin: EdgeInsets.only(right: 5.w),
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              height: 27.w,
              constraints: BoxConstraints(minWidth: 75.w),
              child: TextView(
                text: '#$item',
                fontSize: 13.w,
                color: COLOR.color_8e8e93,
              ).onTap(() => Get.toNamed(Routes.homeDetailListPage,
                  parameters: {"title": item, "classifyId": ""})));
        },
      ),
    );
  }

  ///推荐，爆款，热门，打cal
  Widget _buildTopButton() {
    return Container(
      height: 45.w,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      decoration: BoxDecoration(
          color: COLOR.color_2D2D2D, borderRadius: BorderRadius.circular(10.w)),
      child: Row(
        children: CenterBusiness.values.mapIndexed((index, item) {
          return Expanded(
              child: Row(
            children: [
              ImageView(
                src: CenterBusiness.fromImg(item, _video),
                width: 18.w,
                height: 18.w,
              ),
              5.horizontalSpace,
              TextView(text: item.name)
            ],
          ).onTap(() {
            var businessType = CenterBusinessType.fromType(item.type);
            switch (businessType) {
              case CenterBusinessType.recommend:
              case CenterBusinessType.hotStyle:
              case CenterBusinessType.popular:
                showToast(vc.businessCenterString(businessType));
              case CenterBusinessType.luckyBag:
              case CenterBusinessType.luckyReward:
              case CenterBusinessType.call:
                vc.showDialog(item.type);
                break;
            }
          }));
        }).toList(),
      ),
    );
  }

  ///观看次数、收藏次数、转发次数、下载次数
  Widget _buildCenterButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          _buildItem(
              icon: AppImagePath.player_icon_watch_num, num: _video.exPlayNum),
          _buildItem(
              icon: _video.exLikeIcon,
              num: _video.exLikeNum,
              onTap: () => vc.toggleLike()),
          _buildItem(
              icon: AppImagePath.player_icon_share,
              num: _video.exShareNum,
              onTap: () => Get.toShare()),
          Expanded(
              child: VideoProgressDownloadNewButton(detail: _video, vc: vc)),
        ],
      ),
    );
  }

  ///合集
  Widget _buildVideoCollection() {
    return Container(
      decoration: BoxDecoration(
          color: COLOR.color_2D2D2D, borderRadius: BorderRadius.circular(10.w)),
      width: 1.sw,
      child: Stack(
        children: [
          Column(
            children: [
              Row(
                children: [
                  ImageView(
                    src: AppImagePath.player_icon_video_collection,
                    height: 15.w,
                    width: 15.w,
                  ),
                  5.horizontalSpace,
                  Expanded(
                    child: TextView(
                      text: _video.collectionName ?? "",
                      fontSize: 15.w,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  135.horizontalSpace,
                ],
              ),
              8.verticalSpace,
              SizedBox(
                height: 84.w,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: _video.exCollectionCount,
                  itemBuilder: (BuildContext context, int index) {
                    var item = _video.collectionVideoList?[index];
                    return ImageView(
                      src: item?.cover ?? "",
                      borderRadius: BorderRadius.circular(5.w),
                      height: 84.w,
                      width: 150.w,
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return 5.horizontalSpace;
                  },
                ),
              )
            ],
          ).marginOnly(top: 10.w, bottom: 10.w, left: 10.w),
          Positioned(
            right: 0,
            top: 0.w,
            child: Container(
              height: 27.w,
              alignment: Alignment.center,
              constraints: BoxConstraints(minWidth: 120.w),
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.contain,
                      image: AssetImage(AppImagePath.player_bg_right_mask))),
              child: TextView(
                text: _video.exCollectionText,
                color: COLOR.color_cea3ff,
                fontSize: 11.w,
              ),
            ),
          ),
        ],
      ),
    ).onOpaqueTap(vc.toCollection).sliverBox;
  }

  ///标题
  Widget _buildTitle() {
    return TextView(
      text: _video.title ?? '',
      fontSize: 15.w,
      fontWeight: FontWeight.w400,
      color: Colors.white,
    );
  }

  ///广告
  Widget _buildAdBox() {
    final ads = adHelper.getAdLoadInOrder(AdApiType.INSERT_IMAGE);
    if (ads.isEmpty) return const SizedBox.shrink();
    return AdVideoBanner(
      showIndicator: true,
      adress: AdApiType.INSERT_IMAGE,
    );
  }

  ///更多相似
  Widget _buildMoreHeader() {
    return Row(
      children: [
        ImageView(
          src: AppImagePath.player_icon_guess_like,
          height: 15.w,
          width: 15.w,
        ),
        5.horizontalSpace,
        TextView(
          text: '更多相似视频',
          fontSize: 15.w,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ],
    );
  }

  ///更多相似list
  Widget _buildMoreList() {
    const type = AdApiType.ONE_COLUMN_WATERFALL_VERTICAL;
    final interval = adHelper.getInsertWeight(type);
    final items = vc.guessLikeItems;
    final itemsLength = items.length;

    return HeightedGridView.sliver(
      scrollDirection: Axis.vertical,
      crossAxisCount: 2,
      rowMainAxisAlignment: MainAxisAlignment.start,
      itemCount: adHelper.withAdLength(itemsLength, interval: interval),
      columnSpacing: 10.w,
      itemBuilder: (ctx, i) {
        final model = adHelper.modelByBuildIndex(
          i,
          models: items,
          interval: interval,
          place: type,
        );
        return VideoBaseOrAdCell.smallOnlyName(model, onTapVideo: () {
          if (model is VideoBaseModel) {
            vc.fetchVideoDetailByVideoId(model.videoId ?? 0);
          }
        });
      },
      rowSepratorBuilder: (ctx, i) => 7.verticalSpace,
    );
  }

  ///剧集相关
  Widget _buildVideosHeader() {
    return Row(
      children: [
        TextView(text: "剧集", fontSize: 16.w, color: Colors.white),
        const Spacer(),
        TextView(text: "查看全部", fontSize: 13.w, color: const Color(0xff999999)),
        3.horizontalSpace,
        Image.asset(
          AppImagePath.player_more,
          width: 14.w,
          height: 14.w,
        )
      ],
    ).onTap(() => Get.bottomSheet(
          isDismissible: true,
          isScrollControlled: true,
          backgroundColor: const Color(0xff13141f),
          elevation: 0,
          ChooseSerialVideosNewView(
            controller: vc,
            onTap: (videoId) {
              vc.fetchVideoDetailByVideoId(videoId);
              Get.back();
            },
          ),
        ));
  }

  ///选集相关
  Widget _buildVideos() {
    final gap = 12.w;
    final itemW = (Get.width - 14.w * 2 - 5 * gap) / 6.0;
    var items = _video.videoIds ?? [];
    if (items.length > 6) items = items.sublist(0, 5);
    return Wrap(
      spacing: gap,
      children: items.map((e) {
        final isme = _video.videoId == e;
        final index = items.indexOf(e) + 1;
        final bgColor = isme
            ? COLOR.themeSelectedColor
            : Colors.white.withValues(alpha: 0.1);
        return EasyButton(
          '$index',
          width: itemW,
          height: 36.w,
          backgroundColor: bgColor,
          textStyle: kTextStyle(Colors.white),
          borderRadius: BorderRadius.circular(5.w),
          onTap: () {
            if (isme) return;
            vc.fetchVideoDetailByVideoId(e);
          },
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              15.verticalSpace.sliverBox,
              _buildTitle().sliverBox,
              if (_video.exHasTag) 5.verticalSpace.sliverBox,
              if (_video.exHasTag) _buildTopTags().sliverBox,
              12.verticalSpace.sliverBox,
              _buildTopButton().sliverBox,
              10.verticalSpace.sliverBox,
              _buildCenterButton().sliverBox,
              if (_video.exHasCollection) 12.verticalSpace.sliverBox,
              if (_video.exHasCollection) _buildVideoCollection(),
              if (_video.exHasVideos) 10.verticalSpace.sliverBox,
              if (_video.exHasVideos) _buildVideosHeader().sliverBox,
              if (_video.exHasVideos) 10.verticalSpace.sliverBox,
              if (_video.exHasVideos) _buildVideos().sliverBox,
              if (adHelper.getAdLoadInOrder(AdApiType.INSERT_IMAGE).isNotEmpty)
                12.verticalSpace.sliverBox,
              _buildAdBox().sliverBox,
              if (_guessLike) 12.verticalSpace.sliverBox,
              if (_guessLike) _buildMoreHeader().sliverBox,
              if (_guessLike) 12.verticalSpace.sliverBox,
              if (_guessLike) _buildMoreList(),
            ],
          ),
        ),
      ],
    ).baseMarginHorizontal;
  }
}
