/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:12
 * @LastEditTime: 2025-07-09 14:11:36
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/routes/pages.dart
 */
import 'package:aibaba_app/routes/community_get_pages.dart';
import 'package:aibaba_app/routes/mine_get_pages.dart';
import 'package:aibaba_app/views/comics/comments_page.dart';
import 'package:aibaba_app/views/comics/comments_page_controller.dart';
import 'package:aibaba_app/views/community/blogger/blogger_detail_page.dart';
import 'package:aibaba_app/views/community/blogger/blogger_detail_page_controller.dart';
import 'package:aibaba_app/views/community/detail/community_detail_page.dart';
import 'package:aibaba_app/views/community/detail/community_detail_page_controller.dart';
import 'package:aibaba_app/views/community/release/community_release_page.dart';
import 'package:aibaba_app/views/community/release/community_release_page_controller.dart';
import 'package:aibaba_app/views/community/topic/topic_detail_page.dart';
import 'package:aibaba_app/views/community/topic/topic_detail_page_controller.dart';
import 'package:aibaba_app/views/novel/novel_comments_page.dart';
import 'package:aibaba_app/views/novel/novel_comments_page_controller.dart';
import 'package:aibaba_app/views/player_new/controllers/video_play_new_controller.dart';
import 'package:aibaba_app/views/player_new/video_play_new_page.dart';
import 'package:aibaba_app/views/unbox/unbox_info_page.dart';
import 'package:aibaba_app/views/unbox/unbox_info_page_controller.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/image_viewer/image_viewer_bindings.dart';
import 'package:aibaba_app/components/image_viewer/image_viewer_page.dart';
import 'package:aibaba_app/launch_page.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/views/comics/comics_content_page.dart';
import 'package:aibaba_app/views/comics/comics_content_page_controller.dart';
import 'package:aibaba_app/views/comics/comics_details_page.dart';
import 'package:aibaba_app/views/comics/comics_details_page_controller.dart';
import 'package:aibaba_app/views/comics/comics_page.dart';
import 'package:aibaba_app/views/comics/comics_page_controller.dart';

import 'package:aibaba_app/views/douyin/dou_yin_page.dart';
import 'package:aibaba_app/views/douyin/dou_yin_page_bindings.dart';
import 'package:aibaba_app/views/douyin/short_video_player/short_video_player_page.dart';
import 'package:aibaba_app/views/douyin/short_video_player/short_video_player_page_bindings.dart';
import 'package:aibaba_app/views/game/game_controller.dart';
import 'package:aibaba_app/views/game/game_detail.dart';
import 'package:aibaba_app/views/game/game_detail_controller.dart';
import 'package:aibaba_app/views/game/game_page.dart';
import 'package:aibaba_app/views/main/bindings/main_bindings.dart';
import 'package:aibaba_app/views/main/views/main_page.dart';

import 'package:aibaba_app/views/no_signal/no_net_work_page.dart';
import 'package:aibaba_app/views/no_signal/no_signal.dart';
import 'package:aibaba_app/views/novel/novel_content_page.dart';
import 'package:aibaba_app/views/novel/novel_content_page_controller.dart';
import 'package:aibaba_app/views/novel/novel_detail_voice_page_controller.dart';
import 'package:aibaba_app/views/novel/novel_details_page.dart';
import 'package:aibaba_app/views/novel/novel_details_page_controller.dart';
import 'package:aibaba_app/views/novel/novel_details_voice_page.dart';
import 'package:aibaba_app/views/novel/novel_page.dart';
import 'package:aibaba_app/views/novel/novel_page_controller.dart';
import 'package:aibaba_app/views/player_new/common_player_page.dart';
import 'package:aibaba_app/views/portray/portray_detail.dart';
import 'package:aibaba_app/views/portray/portray_detail_controller.dart';
import 'package:aibaba_app/views/shi_pin/bindings/content/content_wh_bindings.dart';
import 'package:aibaba_app/views/shi_pin/bindings/rank/shi_pin_rank_page_bindings.dart';
import 'package:aibaba_app/views/shi_pin/bindings/station/station_detail_with_ranking_page_bindings.dart';
import 'package:aibaba_app/views/shi_pin/bindings/station/station_detail_with_sorting_page_bindings.dart';
import 'package:aibaba_app/views/shi_pin/views/content/content_wh_page.dart';
import 'package:aibaba_app/views/shi_pin/views/rank/shi_pin_rank_page.dart';
import 'package:aibaba_app/views/shi_pin/views/station/station_detail_with_ranking_page.dart';
import 'package:aibaba_app/views/shi_pin/views/station/station_detail_with_sorting_page.dart';

import 'package:aibaba_app/views/videotag/bindings/tag_videos_page_bindings.dart';
import 'package:aibaba_app/views/videotag/views/tag_videos_page.dart';

import '../views/home/home_collection_detail_list/home_collection_detail_list_logic.dart';
import '../views/home/home_collection_detail_list/home_collection_detail_list_page.dart';
import '../views/home/home_detail_list/home_detail_list_logic.dart';
import '../views/home/home_detail_list/home_detail_list_page.dart';
import '../views/search/search_page.dart';
import '../views/search/search_page_controller.dart';
import '../views/search/search_result/search_result_page.dart';
import '../views/search/search_result/search_result_page_controller.dart';

class Pages {
  Pages._();

  static final pages = [
    GetPage(name: Routes.no_net_work, page: () => const NoNetWorkPage()),
    GetPage(name: Routes.noSignal, page: () => const NoSignalPage()),
    GetPage(
      name: Routes.main,
      page: () => const MainPage(),
      binding: MainBindings(),
    ),
    GetPage(
      name: Routes.launch,
      page: () => const LaunchPage(),
    ),

    GetPage(
      name: Routes.videoPlayNew,
      page: () => const VideoPlayNewPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<VideoPlayNewController>(() => VideoPlayNewController());
      }),
    ),
    GetPage(
      name: Routes.tagVideos,
      page: () => const TagVideosPage(),
      binding: TagVideosPageBindings(),
    ),
    GetPage(
      name: Routes.search,
      page: () => SearchPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SearchPageController());
      }),
    ),
    GetPage(
      name: Routes.searchResult,
      page: () => const SearchResultPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SearchResultPageController());
      }),
    ),
    GetPage(
      name: Routes.collection,
      page: () => HomeCollectionDetailListPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => HomeCollectionDetailListLogic());
      }),
    ),
    GetPage(
      name: Routes.commonplayer,
      page: () => const CommonPlayerPage(),
    ),
    GetPage(
      name: Routes.stationDetailSorting,
      page: () => const StationDetailWithSortingPage(),
      binding: StationDetailWithSortingPageBindings(),
    ),
    GetPage(
      name: Routes.stationDetailRanking,
      page: () => const StationDetailWithRankingPage(),
      binding: StationDetailWithRankingPageBindings(),
    ),
    GetPage(
      name: Routes.imageviewer,
      page: () => const ImageViewer(),
      binding: ImageViewerBindings(),
    ),
    GetPage(
      name: Routes.portrayDetail,
      page: () => const PortrayDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PortrayDetailController());
      }),
    ),

    GetPage(
      name: Routes.game,
      page: () => const GamePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => GameController());
      }),
    ),
    GetPage(
      name: Routes.gameDetail,
      page: () => const GameDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => GameDetailController());
      }),
    ),
    GetPage(
      name: Routes.comics,
      page: () => const ComicsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ComicsPageController());
      }),
    ),

    GetPage(
      name: Routes.commentComic,
      page: () => CommentsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CommentsPageController());
      }),
    ),
    GetPage(
      name: Routes.commentNovel,
      page: () => NovelCommentsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => NovelCommentsPageController());
      }),
    ),
    GetPage(
      name: Routes.homeDetailListPage,
      page: () => const HomeDetailListPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => HomeDetailListLogic());
      }),
    ),
    GetPage(
      name: Routes.comicsDetails,
      page: () => const ComicsDetailsPage(),
      binding: BindingsBuilder(() {
        Get.create(() => ComicsDetailsPageController());
      }),
    ),
    GetPage(
      name: Routes.comicsContent,
      page: () => const ComicsContentPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ComicsContentPageController());
      }),
    ),
    GetPage(
      name: Routes.novel,
      page: () => const NovelPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => NovelPageController());
      }),
    ),
    GetPage(
      name: Routes.novelDetails,
      page: () => const NovelDetailsPage(),
      binding: BindingsBuilder(() {
        Get.create(() => NovelDetailsPageController());
      }),
    ),
    GetPage(
      name: Routes.novelVoiceDetails,
      page: () => const NovelDetialsVoiceDetailsPage(),
      binding: BindingsBuilder(() {
        Get.create(() => NovelDetailVoicePageController());
      }),
    ),
    GetPage(
      name: Routes.novelContent,
      page: () => const NovelContentPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => NovelContentPageController());
      }),
    ),
    ...shortVideoRelated,
    ...content,
    ...community,
    ...MinePage.mine,
    // ...CommunityGetPages.pages,
  ];

  /// ******************短视频相关
  static final shortVideoRelated = <GetPage>[
    GetPage(
      name: Routes.shortvideoplayer,
      page: () => const ShortVideoPlayerPage.local(),
      binding: ShortVideoPlayerPageBindings(),
    ),
    GetPage(
      name: Routes.douYin,
      page: () => const DouYinPage(),
      binding: DouYinPageBindings(),
    )
  ];

  static final content = <GetPage>[
    GetPage(
      name: Routes.contentWh,
      page: () => const ContentWhPage(),
      binding: ContentWhPageBindings(),
    ),
    GetPage(
      name: Routes.rank,
      page: () => const ShiPinRankPage(),
      binding: ShiPinRankPageBindings(),
    ),
  ];

  static final community = <GetPage>[
    GetPage(
      name: Routes.communityDetail,
      page: () => const CommunityDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CommunityDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.topicDetail,
      page: () => const TopicDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => TopicDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.communityRelease,
      page: () => const CommunityReleasePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CommunityReleasePageController());
      }),
    ),
    GetPage(
      name: Routes.bloggerDetail,
      page: () => const BloggerDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => BloggerDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.unboxPage,
      page: () => const UnboxInfoPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => UnboxInfoPageController());
      }),
    ),
  ];
}
