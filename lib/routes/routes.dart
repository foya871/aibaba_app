/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-24 10:51:11
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-09 14:11:08
 * @FilePath: /aibaba_app/lib/routes/routes.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:aibaba_app/model/comics/comic_catagory.dart';
import 'package:aibaba_app/model/novel/novel_station.dart';
import 'package:aibaba_app/views/player_new/controllers/video_play_new_controller.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/model/classify/classify_models.dart';
import 'package:aibaba_app/model/station_model.dart';
import 'package:aibaba_app/utils/enum.dart';
import '../model/comics/comics_book.dart';
import '../model/lives_model.dart';
import '../model/video_base_model.dart';

abstract class Routes {
  Routes._();

  static const no_net_work = '/no_net_work';
  static const noSignal = '/no_signal';
  static const main = '/home';

  static const stationDetailSorting = '/station/detail/sorting';
  static const stationDetailRanking = '/station/detail/ranking';
  static const contentWh = '/content/wh';
  static const rank = '/rank';

  static const videoBox = '/videobox';

  static const launch = '/launch';
  static const videoPlayNew = '/videoPlayNew';
  static const liveplay = '/liveplay';

  static const portray = '/portray'; //写真
  static const portrayDetail = '/portray/detail'; //写真详情
  static const game = '/game'; //黄油
  static const gameDetail = '/game/detail'; //黄油详情
  static const search = '/search';
  static const searchResult = '/searchResult';
  static const collection = '/collection';
  static const tagVideos = '/tagVideos';
  static const producer = '/producer';
  static const creatorlist = '/creatorlist';
  static const starlist = '/starlist';
  static const shareRecord = '/shareRecord';
  static const annews = '/annews';
  static const commonplayer = '/commonplayer';
  static const webview = '/webview';

  static const addlitevideos = '/addlitevideos';
  static const choosetags = "/choosetags";
  static const addliteVideoRule = "/addliteVideoRule";

  ///home
  static const homeRecommend = '/homev/recommend';
  static const customCategory = '/custom/category';

  ///community
  static const communityRelease = '/community/release';
  static const communityDetail = '/community/detail';
  static const bloggerDetail = '/community/blogger/detail';
  static const topicDetail = '/community/topic/detail';

  ///unbox
  static const unboxPage = '/unbox/unboxPage';

  ///engagement
  static const engagementDetail = '/engagement/engagementDetail';
  static const engagementStationMorePage =
      '/engagement/engagementStationMorePage';
  static const engagement_search = '/engagement/search';
  static const engagement_search_result = '/engagement/search/result';

  static const shortvideoplayer = '/shortvideoplayer';

  static const welfare = '/welfare';

  static const adultGameStrategy = '/adult/game/strategy';

  static const adultGameListByCollection = '/adult/game/list/by/collection';

  static const adultGameDetail = '/adult/game/detail';

  static const adultGameSearchResult = '/adult/game/search/result';

  static const audltGameSearchHot = '/audlt/game/search/hot';

  //comics
  static const bookshelf = '/bookshelf';

  // 抖音
  static const douYin = '/douyin';
  static const rainbowHot = '/rainbowHot';

  // 播单详情
  static const playlistDetail = '/playlistDetail';

  static const imageviewer = '/imageviewer';

  ///mine
  static const mineLoginRegister = '/mine/login_register'; //登录注册
  static const mineEdit = '/mine/edit'; //个人信息编辑
  static const minePurchase = '/mine/purchase'; //购买记录
  static const mineLike = '/mine/like'; //我的喜欢
  static const mineHistory = '/mine/history'; //观看记录
  static const mineDownload = '/mine/download'; //下载记录
  static const vip = '/mine/vip'; // VIP
  static const mineRechargeRecord = '/mine/recharge_record'; //充值记录
  static const withdraw = '/mine/withdraw'; //提现
  static const withdrawRecord = '/mine/withdraw_record'; //提现记录
  static const share = '/mine/share'; //分享
  static const mineUserHome = '/mine/user_home'; //个人主页
  static const mineFollow = '/mine/follow'; //关注
  static const mineExchange = '/mine/exchange'; //领取兑换
  static const mineExchangeRecord = '/mine/exchange_record'; //兑换记录
  static const minePublish = '/mine/publish'; //我的作品
  static const mineBusiness = '/mine/business'; //商务合作

  static const mineMessageCenter = '/mine/message/message_center'; //消息中心
  static const mineMessageDetail = '/mine/message/message_detail'; //会话详情
  static const mineMessageLike = '/mine/message/like'; //会话详情 - 点赞
  static const mineMessageAttention = '/mine/message/attention'; //会话详情 - 关注
  static const mineMessageComment = '/mine/message/comment'; //会话详情 - 评论
  static const mineMessageSystem = '/mine/message/system'; //会话详情 - 系统通知

  /// meet
  static const meet = '/meet'; //翻牌子
  static const selectCity = '/meet/selectCity'; //选择城市
  static const meetDetail = '/meet/meetDetail'; //楼凤详情
  static const unlockRecord = '/meet/unlockRecord'; // 翻牌子解锁记录

  /// 漫画
  static const comics = '/meet/comics'; //漫画
  static const comicsDetails = '/meet/comics/details'; //漫画详情
  static const comicsContent = '/meet/comics/content'; //漫画内容

  static const homeDetailListPage = '/meet/comics/homeDetailListPage'; //标签

  /// 小说
  static const novel = '/meet/novel'; //小说
  static const novelDetails = '/meet/novel/details'; //小说详情
  static const novelVoiceDetails = '/meet/novel/voiceDetails'; //小说详情
  static const novelContent = '/meet/novel/content'; //小说内容

  static const commentComic = '/meet/comic/comment'; //漫画评论
  static const commentNovel = '/meet/novel/comment'; //小说评论
}

// 带参页面，统一写到这里
extension ToNamedWithParamsGet on GetInterface {
  offHome() => offNamed(Routes.main);

  toPlayVideo({required int videoId}) => toPlayVideoNew(videoId: videoId);
  toPlayVideoNew({required int videoId}) {
    if (Get.isRegistered<VideoPlayNewController>()) {
      final vc = Get.find<VideoPlayNewController>();
      vc.fetchVideoDetailByVideoId(videoId);
      until((route) =>
          (route.settings.name ?? '').startsWith(Routes.videoPlayNew));
      return;
    }
    toNamed(Routes.videoPlayNew, arguments: videoId);
  }

  toPortrayDetail({required int portrayId}) => toNamed(
        Routes.portrayDetail,
        parameters: {
          'portrayId': portrayId.toString(),
        },
      );

  toGameDetail({required int gameId}) => toNamed(
        Routes.gameDetail,
        parameters: {
          'gameId': gameId.toString(),
        },
      );

  toVideoBoxByURL({
    required String url,
    String? videoCover,
  }) =>
      toNamed(Routes.commonplayer, arguments: url);

  toStationDetail(StationModel station) {
    if (station.detailStyle == StationDetailStyle.rank) {
      toNamed(
        Routes.stationDetailRanking,
        arguments: {'station': station},
      );
    } else {
      toNamed(
        Routes.stationDetailSorting,
        arguments: {'station': station},
      );
    }
  }

  ///去搜索页面
  ///[classifyId] 分类id
  ///[videoType] 视频类型 1:长视频 2:短视频
  toSearchPage({required int classifyId}) => toNamed(Routes.search, arguments: {
        'classifyId': classifyId,
      });

  toImageViewer(List<String> images, {int? currentIndex}) => toNamed(
        Routes.imageviewer,
        arguments: images,
        parameters: currentIndex != null
            ? {
                "index": currentIndex.toString(),
              }
            : {},
      );

  toShortVideoPlay(List<VideoBaseModel> items, {required int? initId}) =>
      toNamed(
        Routes.shortvideoplayer,
        arguments: {'videos': items, 'initId': initId},
      );

// toProductDetail({required int id}) => toNamed(
//       Routes.productDetail,
//       parameters: {'id': id.toString()},
//     );

// toResourceDetail({required int id}) => toNamed(
//       Routes.resourceDetail,
//       parameters: {'id': id.toString()},
//     );

  toCommunityRelease() => toNamed(
        Routes.communityRelease,
      );

  toCommunityDetail({required int dynamicId}) => toNamed(
        Routes.communityDetail,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );

  toBloggerDetail({required int userId}) => toNamed(
        Routes.bloggerDetail,
        parameters: {
          'userId': '$userId',
        },
      );

  toTopicDetail({required String topic}) => toNamed(
        Routes.topicDetail,
        parameters: {
          'topic': topic,
        },
      );

  toUnboxPage() => toNamed(
        Routes.unboxPage,
      );

  toEngagementDetail({required int meetUserId}) => toNamed(
        Routes.engagementDetail,
        parameters: {
          'meetUserId': '$meetUserId',
        },
      );

  toEngagementStationMore(
          {required int stationId, required String stationName}) =>
      toNamed(
        Routes.engagementStationMorePage,
        parameters: {
          'stationId': '$stationId',
          'stationName': stationName,
        },
      );

  toAdultGameSearchResultByWord(String word) => toNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toAdultGameSearchResultByWordReplace(String word) => offNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toPlaylistDetail(int playlistId) =>
      toNamed(Routes.playlistDetail, arguments: {'playlistId': playlistId});

  toShare() => toNamed(Routes.share);

  ///去会员界面
  toVip() => toNamed(Routes.vip, arguments: 0);

  toWallet() => toNamed(Routes.vip, arguments: 1);

  toRank(ClassifyModel classify, ShiPinRankType rankType, String title) =>
      toNamed(
        Routes.rank,
        arguments: {'classify': classify, 'rankType': rankType, "title": title},
      );

  // 短视频
  toTagVideosFromShort(String tagsTitle) => _toTagVideos(tagsTitle, type: 2);

  // toTagVideosFromLieQi(String tagsTitle) => _toTagVideos(tagsTitle, type: 3); // 猎奇
  toTagVideos(String tagsTitle) => _toTagVideos(tagsTitle, type: 1);

  _toTagVideos(String tagsTitle, {required int type}) =>
      toNamed(Routes.tagVideos, arguments: {
        'tagsTitle': tagsTitle,
        'type': type,
      });

  ///直播
  toLivePlay(Girls model) => toNamed(Routes.liveplay, arguments: model);

  ///楼凤详情
  toMeetDetail({required int meetUserId}) {
    toNamed(Routes.meetDetail, arguments: {
      "meetUserId": meetUserId,
    });
  }

  toComicMore(ComicCategory? model) {
    Get.toNamed(Routes.comics, arguments: {
      "categoryStation": model,
    });
  }

  toNovelMore(NovelStation? model) {
    Get.toNamed(Routes.novel, arguments: {
      "categoryStation": model,
    });
  }

  toGameMore(StationModel? model) {
    Get.toNamed(Routes.game, arguments: {
      "categoryStation": model,
    });
  }

  //去漫画详情
  toComicsDetail(
      {required int comicsId, ComicsBookModel? model, bool isPrevent = false}) {
    toNamed(
      Routes.comicsDetails,
      preventDuplicates: isPrevent,
      arguments: {
        'comicsId': comicsId,
        'comicsModel': model,
      },
    );
  }

  toCommicComments(
          {required int dynamicId,
          required String isLike,
          required String likeNum}) =>
      toNamed(
        Routes.commentComic,
        parameters: {
          'dynamicId': '$dynamicId',
          'isLike': isLike,
          'likeNum': likeNum,
        },
      );
  toNovelComments({required int dynamicId}) => toNamed(
        Routes.commentNovel,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );

  //去漫画阅读内容
  toComicsContent(
      {required ChapterList chapter,
      required ComicsBookModel comics,
      List<ChapterList>? chapters}) {
    toNamed(Routes.comicsContent, arguments: {
      'chapter': chapter,
      'comics': comics,
      'chapters': chapters,
      "index": chapters?.indexOf(chapter),
    });
  }

  toNovelReadContent({required int fictionId, required int chapterIndex}) =>
      toNamed(
        Routes.novelContent,
        arguments: {
          'fictionId': fictionId,
          'chapterIndex': chapterIndex,
        },
      );

  //去小说详情
  toNovelDetail({required int fictionId, bool isPrevent = false}) {
    toNamed(
      Routes.novelDetails,
      preventDuplicates: isPrevent,
      arguments: {
        'fictionId': fictionId,
      },
    );
  }

  toNovelVoiceDetail({required int fictionId, bool isPrevent = false}) {
    toNamed(
      Routes.novelVoiceDetails,
      preventDuplicates: isPrevent,
      arguments: {
        'fictionId': fictionId,
      },
    );
  }
}
