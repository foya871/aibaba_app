import 'package:json2dart_safe/json2dart.dart';

class NovelDetail {
  String? authorName;
  String? backImg;
  bool? canWatch;
  int? chapterNewNum;
  List<Chapters>? chapters;
  int? commentNum;
  String? coverImg;
  String? createdAt;
  String? domain;
  bool? end;
  int? fakeLikes;
  int? fakeFavorite;
  int? fakeShareNum;
  int? fakeWatchTimes;
  int? feeType;
  int? fictionId;
  int? fictionSpace;
  String? fictionTitle;
  int? fictionType;
  String? info;
  bool? isLike;
  bool? isFavorite;
  String? logo;
  String? nickName;
  int? price;
  int? reasonType;
  List<TagList>? tagList;
  String? updatedAt;
  int? userId;

  NovelDetail({
    this.authorName,
    this.backImg,
    this.fakeFavorite,
    this.canWatch,
    this.chapterNewNum,
    this.chapters,
    this.commentNum,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.end,
    this.fakeLikes,
    this.fakeShareNum,
    this.fakeWatchTimes,
    this.feeType,
    this.fictionId,
    this.fictionSpace,
    this.fictionTitle,
    this.fictionType,
    this.info,
    this.isLike,
    this.isFavorite,
    this.logo,
    this.nickName,
    this.price,
    this.reasonType,
    this.tagList,
    this.updatedAt,
    this.userId,
  });

  bool get isAudio => fictionType == 2;

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('authorName', this.authorName)
      ..put('backImg', this.backImg)
      ..put('canWatch', this.canWatch)
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('chapters', this.chapters?.map((v) => v.toJson()).toList())
      ..put('commentNum', this.commentNum)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('domain', this.domain)
      ..put('end', this.end)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeFavorite', this.fakeFavorite)
      ..put('fakeShareNum', this.fakeShareNum)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('feeType', this.feeType)
      ..put('fictionId', this.fictionId)
      ..put('fictionSpace', this.fictionSpace)
      ..put('fictionTitle', this.fictionTitle)
      ..put('fictionType', this.fictionType)
      ..put('info', this.info)
      ..put('isLike', this.isLike)
      ..put('isFavorite', this.isFavorite)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('price', this.price)
      ..put('reasonType', this.reasonType)
      ..put('tagList', this.tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  NovelDetail.fromJson(Map<String, dynamic> json) {
    this.authorName = json.asString('authorName');
    this.backImg = json.asString('backImg');
    this.canWatch = json.asBool('canWatch');
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.chapters = json.asList<Chapters>(
        'chapters', (v) => Chapters.fromJson(Map<String, dynamic>.from(v)));
    this.commentNum = json.asInt('commentNum');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.domain = json.asString('domain');
    this.end = json.asBool('end');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeFavorite = json.asInt('fakeFavorite');
    this.fakeShareNum = json.asInt('fakeShareNum');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.feeType = json.asInt('feeType');
    this.fictionId = json.asInt('fictionId');
    this.fictionSpace = json.asInt('fictionSpace');
    this.fictionTitle = json.asString('fictionTitle');
    this.fictionType = json.asInt('fictionType');
    this.info = json.asString('info');
    this.isLike = json.asBool('isLike');
    this.isFavorite = json.asBool('isFavorite');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.price = json.asInt('price');
    this.reasonType = json.asInt('reasonType');
    this.tagList = json.asList<TagList>(
        'tagList', (v) => TagList.fromJson(Map<String, dynamic>.from(v)));
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static NovelDetail toBean(Map<String, dynamic> json) =>
      NovelDetail.fromJson(json);
}

class Chapters {
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;

  Chapters({
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('chapterId', this.chapterId)
      ..put('chapterNum', this.chapterNum)
      ..put('chapterTitle', this.chapterTitle);
  }

  Chapters.fromJson(Map<String, dynamic> json) {
    this.chapterId = json.asInt('chapterId');
    this.chapterNum = json.asInt('chapterNum');
    this.chapterTitle = json.asString('chapterTitle');
  }
}

class TagList {
  int? tagId;
  String? title;

  TagList({
    this.tagId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('tagId', this.tagId)
      ..put('title', this.title);
  }

  TagList.fromJson(Map<String, dynamic> json) {
    this.tagId = json.asInt('tagId');
    this.title = json.asString('title');
  }
}
