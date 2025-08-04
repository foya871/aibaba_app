import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/video/video_detail_model.dart';
import 'package:aibaba_app/views/player_new/helper/ext.dart';

/// 倍数枚举
enum Speed {
  speed_1(1.0, AppImagePath.player_icon_speed_1),
  speed_1_5(1.5, AppImagePath.player_icon_speed_1_5),
  speed_2(2.0, AppImagePath.player_icon_speed_2),
  speed_3(3.0, AppImagePath.player_icon_speed_3),
  ;

  final double speed;

  final String images;

  const Speed(this.speed, this.images);

  //trans
  static Speed fromSpeed(double speed) {
    return Speed.values
        .firstWhere((e) => e.speed == speed, orElse: () => Speed.speed_1);
  }
}

/// 中间按钮业务
/// 推荐、爆款、热门、打call
/// 打call和爆款是同一个逻辑
enum CenterBusiness {
  recommend(
    '推荐',
    1,
  ),
  hotStyle(
    '爆款',
    2,
  ),
  popular(
    '热门',
    3,
  ),
  call(
    '打call',
    4,
  ),
  ;

  final String name;
  final int type;

  const CenterBusiness(
    this.name,
    this.type,
  );

  //获取对应状态的图片
  static String fromImg(CenterBusiness type, VideoDetail item) {
    switch (type) {
      case CenterBusiness.recommend:
        return item.exRecommendImage;
      case CenterBusiness.hotStyle:
        return item.exHotImage;
      case CenterBusiness.popular:
        return item.exPopularImage;
      case CenterBusiness.call:
        return AppImagePath.player_icon_call;
    }
  }
}

/// 福袋的业务模式
/// 去观看，领取福袋，消失
enum LucyMode { toWatch, receive, dismiss }

///弹窗类型
enum CenterBusinessType {
  luckyBag('福袋专属', -1, '立即观看', '观看此视频领取奖励', true, false),
  luckyReward('福袋奖励', -2, '领取', '恭喜您获得 %s %s', true, true),
  recommend('小编推荐', 1, '赞同小编', '卑微小编泣血推荐', false, false),
  hotStyle('爆款视频', 2, '立即推荐', '此视频已超过 %s 位用户推荐', false, true),
  popular('热门视频', 3, '我要点赞', '此视频已有 %s 位用户喜欢过', false, true),
  call('爆款视频', 4, '立即推荐', '此视频已超过 %s 位用户推荐', false, true),
  ;

  final String title;
  final int type;
  final String bottomText;
  final String centerText;
  final bool showTopImg;
  final bool haveDynamic;

  const CenterBusinessType(this.title, this.type, this.bottomText,
      this.centerText, this.showTopImg, this.haveDynamic);

  //trans
  /// 打call点击用默认的hotStyle
  static CenterBusinessType fromType(int type) {
    return CenterBusinessType.values.firstWhere((e) => e.type == type,
        orElse: () => CenterBusinessType.hotStyle);
  }
}
