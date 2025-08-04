import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/video/video_detail_model.dart';
import 'package:aibaba_app/views/player_new/helper/enums.dart';

import '../../../utils/utils.dart';

/// 视频详情业务判断拓展
extension VideoBusiness on VideoDetail {
  /// 显示推荐图标
  String get exRecommendImage {
    String icon;
    if (recommendIcon == true) {
      icon = AppImagePath.player_icon_recommend_selected;
    } else {
      icon = AppImagePath.player_icon_recommend_normal;
    }
    return icon;
  }

  /// 显示爆款图标
  String get exHotImage {
    String icon;
    if ((goViralLikes ?? 0) > 50) {
      icon = AppImagePath.player_icon_hot_style_selected;
    } else {
      icon = AppImagePath.player_icon_hot_style_normal;
    }
    return icon;
  }

  /// 显示热门图标
  String get exPopularImage {
    String icon;
    if ((realLikes ?? 0) > 50) {
      icon = AppImagePath.player_icon_popular_selected;
    } else {
      icon = AppImagePath.player_icon_popular_normal;
    }
    return icon;
  }

  ///播放数量
  String get exPlayNum => Utils.numFmt(fakeWatchNum ?? 0);

  ///喜欢数量
  String get exLikeNum => Utils.numFmt(fakeLikes ?? 0);

  ///转发数量
  String get exShareNum => Utils.numFmt(fakeShareNum ?? 0);

  /// 下载数量
  String get exLikeIcon => like ?? false
      ? AppImagePath.player_icon_like_selected
      : AppImagePath.player_icon_like_noraml;

  ///合集最多显示5个
  int get exCollectionCount => collectionVideoList?.take(5).length ?? 0;

  ///合集右上角名字
  String get exCollectionText =>
      '${Utils.numFmt(fakeCollectionWatchNum ?? 0)}人观看过此合集';

  ///是否有剧集
  bool get exHasVideos => videoIds?.isNotEmpty == true;

  ///是否有合集
  bool get exHasCollection => collectionVideoList?.isNotEmpty == true;

  ///是否有Tags
  bool get exHasTag => tagTitles?.isNotEmpty == true;

  /// 获取显示模式
  LucyMode get exLucyMode {
    if (canWatch == true && luckyBag == false) {
      /// 可以观看，没有福袋，不显示
      return LucyMode.dismiss;
    } else if (canWatch == false && luckyBag == true) {
      /// 不能观看，有福袋，显示观看完整版
      return LucyMode.toWatch;
    } else if (canWatch == true && luckyBag == true) {
      /// 可以观看，有福袋，显示领取奖励
      return LucyMode.receive;
    } else {
      return LucyMode.dismiss;
    }
  }

  ///是否可以显示线路
  bool get exIsShowLine => exLucyMode == LucyMode.dismiss;
}
