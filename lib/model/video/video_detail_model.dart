/*
 * @Author: wangdazhuang
 * @Date: 2025-02-19 19:31:35
 * @LastEditTime: 2025-02-25 14:02:37
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /aibaba_app/lib/model/play/video_detail_model.dart
 */
import 'package:aibaba_app/model/video_actress_model.dart';
import 'package:get/get.dart';
import 'package:json2dart_safe/json2dart.dart';
import 'package:aibaba_app/env/environment_service.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../utils/enum.dart';
import '../../utils/extension.dart';
import '../axis_cover.dart';
import 'cdn_model.dart';

class VideoDetail extends AxisCover {
  bool? isAttention;
  bool? canWatch;
  bool? luckyBag;
  String? checkSum;
  int? commentNum;
  int? fakeCollectionWatchNum;
  int? downloadCount;
  List<String>? coverImg;
  List<VideoContentModel>? collectionVideoList;
  String? createdAt;
  String? collectionName;
  int? fakeFavorites;
  int? collectionId;
  int? fakeLikes;
  bool? like;
  bool? isFavorite;
  bool? recommendIcon;
  int? height;
  int? fakeWatchNum;
  int? fakeShareNum;
  int? goViralLikes;
  int? realLikes;

  String? logo;
  String? nickName;
  String? playPath;
  int? playTime;
  double? price;
  VideoReasonTypeEnum? reasonType;
  int? size;
  List<String>? tagTitles;
  String? title;
  int? userId;
  int? videoId;
  int? videoType;
  int? videoMark;
  String? videoUrl;
  int? width;
  String? authKey;
  CdnRsp? cdnRes;
  int? bu;
  int? workNum;
  List<int>? videoIds;

  String get playerPath => Environment.buildAuthPlayUrlString(
      videoUrl: videoUrl, authKey: authKey, id: cdnRes?.id);

  @override
  String get vCover => coverImg?.firstOrNull ?? '';

  @override
  String get hCover => coverImg?.firstOrNull ?? '';

  String get priceText => price?.toStringAsShort() ?? '';

  double get discountPrice {
    final originPrice = price ?? 0;
    final discount = Get.find<UserService>().user.vipGoldVideoDis ?? 0;
    if (discount > 0) {
      return originPrice * discount;
    }
    return originPrice;
  }

  void onToggleLikeSuccess() {
    final old = like ?? false;
    if (old) {
      fakeLikes = fakeLikes! - 1;
      if (fakeLikes! < 0) {
        fakeLikes = 0;
      }
    } else {
      fakeLikes = fakeLikes! + 1;
    }
    like = !old;
  }

  void onToggleFavSuccess() {
    final old = isFavorite ?? false;
    if (old) {
      fakeFavorites = fakeFavorites! - 1;
      if (fakeFavorites! < 0) {
        fakeFavorites = 0;
      }
    } else {
      fakeFavorites = fakeFavorites! + 1;
    }
    isFavorite = !old;
  }

  void onToggleAttentionSuccess() {
    final old = isAttention ?? false;
    isAttention = !old;
  }

  VideoDetail.fromJson(Map<String, dynamic> json) {
    canWatch = json.asBool('canWatch');
    luckyBag = json.asBool('luckyBag');
    checkSum = json.asString('checkSum');
    commentNum = json.asInt('commentNum');
    fakeCollectionWatchNum = json.asInt('fakeCollectionWatchNum');
    downloadCount = json.asInt('downloadCount');
    coverImg = json.asList<String>('coverImg');
    collectionVideoList = json.asList<VideoContentModel>('collectionVideoList',
        (v) => VideoContentModel.fromJson(v as Map<String, dynamic>));
    createdAt = json.asString('createdAt');
    collectionName = json.asString('collectionName');
    fakeFavorites = json.asInt('fakeFavorites');
    collectionId = json.asInt('collectionId');
    fakeLikes = json.asInt('fakeLikes');
    height = json.asInt('height');
    like = json.asBool('like');
    isFavorite = json.asBool("isFavorite");
    recommendIcon = json.asBool("recommendIcon");
    isAttention = json.asBool('isAttention');
    fakeWatchNum = json.asInt("fakeWatchNum");
    fakeShareNum = json.asInt("fakeShareNum");
    goViralLikes = json.asInt("goViralLikes");
    realLikes = json.asInt("realLikes");
    // 'https://live-par-2-abr.livepush.io/vod/bigbuckbunnyclip.mp4';
    playPath = json.asString('playPath');
    playTime = json.asInt('playTime');
    price = json.asDouble('price');
    reasonType = json.asInt('reasonType');
    size = json.asInt('size');
    tagTitles = json.asList<String>('tagTitles');
    title = json.asString('title');
    videoId = json.asInt('videoId');
    videoType = json.asInt('videoType');
    videoMark = json.asInt('videoMark');
    videoUrl = json.asString('videoUrl');
    width = json.asInt('width');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    userId = json.asInt('userId');
    cdnRes = json.asBean(
        "cdnRes", (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));
    authKey = json.asString("authKey");
    bu = json.asInt('bu');
    workNum = json.asInt('workNum');
    videoIds = json.asList<int>('videoIds');
  }

  static dynamic toBean(Map json) =>
      VideoDetail.fromJson(Map<String, dynamic>.from(json));
}
