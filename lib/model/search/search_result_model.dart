import 'package:json2dart_safe/json2dart.dart';
import 'package:aibaba_app/model/novel/novel_model.dart';
import 'package:aibaba_app/model/search/same_city_model.dart';
import 'package:aibaba_app/model/search/search_comic_model.dart';
import 'package:aibaba_app/model/search/search_post_model.dart';
import 'package:aibaba_app/model/search/search_topic_model.dart';
import 'package:aibaba_app/model/search/search_video_result_model.dart';

import '../comics/comics_book.dart';
import '../community/community_model.dart';
import '../community/community_topic_model.dart';
import '../game/game_cell_model.dart';
import '../novel/novel_list.dart';
import '../portray/portray_cell_model.dart';
import '../video_base_model.dart';

class SearchResultModel {
  List<VideoBaseModel>? videoList;
  List<CommunityModel>? dynamicList;
  List<ComicsBookModel>? comicsList;
  List<PortrayCellModel>? pictureList;
  List<NovelList>? fictionList;

  List<SameCityModel>? meetUserList;
  List<CommunityTopicModel>? topicList;
  List<GameCellModel>? adultGameList;

  SearchResultModel({
    videoList,
    dynamicList,
    comicsList,
    pictureList,
    fictionList,
    meetUserList,
    topicList,
    adultGameList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('videoList', videoList?.map((v) => v.toJson()).toList())
      ..put('dynamicList', dynamicList?.map((v) => v.toJson()).toList())
      ..put('comicsList', comicsList?.map((v) => v.toJson()).toList())
      ..put('pictureList', pictureList?.map((v) => v.toJson()).toList())
      ..put('fictionList', fictionList?.map((v) => v.toJson()).toList())
      ..put('meetUserList', meetUserList?.map((v) => v.toJson()).toList())
      ..put('topicList', topicList?.map((v) => v.toJson()).toList())
      ..put('adultGameList', adultGameList?.map((v) => v.toJson()).toList());
  }

  SearchResultModel.fromJson(Map<String, dynamic> json) {
    videoList = json.asList<VideoBaseModel>(
        'videoList', (v) => VideoBaseModel.fromJson(v as Map<String, dynamic>));
    dynamicList = json.asList<CommunityModel>('dynamicList',
        (v) => CommunityModel.fromJson(v as Map<String, dynamic>));
    comicsList = json.asList<ComicsBookModel>('comicsList',
        (v) => ComicsBookModel.fromJson(v as Map<String, dynamic>));
    pictureList = json.asList<PortrayCellModel>('pictureList',
        (v) => PortrayCellModel.fromJson(v as Map<String, dynamic>));
    fictionList = json.asList<NovelList>(
        'fictionList', (v) => NovelList.fromJson(v as Map<String, dynamic>));
    meetUserList = json.asList<SameCityModel>('meetUserList',
        (v) => SameCityModel.fromJson(v as Map<String, dynamic>));
    topicList = json.asList<CommunityTopicModel>('topicList',
        (v) => CommunityTopicModel.fromJson(v as Map<String, dynamic>));
    adultGameList = json.asList<GameCellModel>('adultGameList',
        (v) => GameCellModel.fromJson(v as Map<String, dynamic>));
  }

  static SearchResultModel toBean(Map<String, dynamic> json) =>
      SearchResultModel.fromJson(json);
}
