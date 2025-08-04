import 'package:aibaba_app/assets/styles.dart';
import 'package:aibaba_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/utils/ad_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../components/image_view.dart';
import '../../components/no_more/no_data_sliver_list.dart';
import '../../generate/app_image_path.dart';
import '../../model/community/community_topic_model.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import '../../utils/extension.dart';
import 'wai_wang_page_controller.dart';

class WaiWangPage extends GetView<WaiWangPageController> {
  const WaiWangPage({super.key});

  Widget _buildSearch() => Container(
        decoration: BoxDecoration(
          color: COLOR.color_2D2D2D,
          borderRadius: BorderRadius.circular(16.w),
        ),
        padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 8.w),
        child: Row(
          spacing: 5.w,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppImagePath.waiwang_search,
              width: 15.w,
              height: 15.w,
            ),
            Text(
              '搜一搜',
              style: TextStyle(
                fontSize: 14.w,
                color: COLOR.color_999999,
              ),
            ),
          ],
        ),
      ).onOpaqueTap(() => Get.toSearchPage(classifyId: 0));

  Widget _buildAiEntry() => Image.asset(
        AppImagePath.waiwang_ai,
        width: 174.w,
        height: 55.w,
        fit: BoxFit.cover,
      ).onTap(() => jump2Ai());

  Widget _buildChaDang() => Image.asset(
        AppImagePath.waiwang_cha_dang,
        width: 174.w,
        height: 55.w,
        fit: BoxFit.cover,
      ).onTap(() {
        Get.toUnboxPage();
      });

  Widget _buildOneTopic(CommunityTopicModel topic) => Stack(
        children: [
          ImageView(
            src: topic.backgroundImg ?? '',
            width: double.infinity,
            height: 100.w,
            fit: BoxFit.cover,
            borderRadius: Styles.borderRadius.all(8.w),
          ),
          Positioned.fill(
            child: Image.asset(
              AppImagePath.waiwang_topic_bg_mask,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          Positioned.fill(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  topic.name ?? '',
                  style: TextStyle(
                    fontSize: 18.w,
                    color: COLOR.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  (topic.introduction ?? ''),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.w,
                    color: COLOR.color_cea3ff,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ).center,
          )
        ],
      );

  Widget _buildSilverTopics() => Obx(
        () {
          final data = controller.data;
          final dataInited = controller.dataInited;
          return NoDataSliverList.separated(
            itemCount: data.length,
            itemBuilder: (ctx, i) => _buildOneTopic(data[i]).onTap(() {
              final isVip = Get.find<UserService>().isVIP;
              if (!isVip) {
                ///开通VIP
                showToOpenVipDialog(Get.context!);
                return;
              }
              Get.toTopicDetail(topic: data[i].name ?? '');
            }),
            separatorBuilder: (ctx, i) => 10.verticalSpaceFromWidth,
            noData: dataInited,
          );
        },
      );

  Widget _buildHead() => Column(
        spacing: 15.w,
        children: [
          _buildSearch().centerRight,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildAiEntry(),
              _buildChaDang(),
            ],
          )
        ],
      );

  Widget _buildBody() => BaseRefreshSimpleWidget(
        controller,
        child: CustomScrollView(
          slivers: [
            _buildHead().marginBottom(15.w).sliver,
            _buildSilverTopics(),
          ],
        ),
      ).baseMarginHorizontal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: VisibilityDetector(
        key: const Key('waiwang'),
        child: SafeArea(child: _buildBody()),
        onVisibilityChanged: (info) {
          final visbile = info.visibleFraction;
          if (visbile == 1.0) {
            ///
            Get.find<UserService>().updateAPIUserInfo();
          }
        },
      ),
    );
  }
}
