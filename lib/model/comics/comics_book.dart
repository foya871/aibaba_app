import 'package:json2dart_safe/json2dart.dart';

class ComicsBookModel {
  String? id;
  String? authorName;
  String? backImg;
  List<ChapterList>? chapterList;
  int? chapterNewNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  String? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeFavorite;
  int? fakeWatchTimes;
  String? info;
  bool? isBooking;
  bool? isEnd;
  bool? isLike;
  bool? isFavorite;
  int? lastReadChapterId;
  String? logo;
  String? nickName;
  List<StationList>? stationList;
  List<TagList>? tagList;
  String? updatedAt;
  int? userId;
  int? firstChapterId;

  ComicsBookModel(
      {this.authorName,
      this.id,
      this.backImg,
      this.chapterList,
      this.chapterNewNum,
      this.classList,
      this.comicsId,
      this.comicsTitle,
      this.coverImg,
      this.createdAt,
      this.domain,
      this.fakeLikes,
      this.fakeFavorite,
      this.fakeWatchTimes,
      this.info,
      this.isBooking,
      this.isEnd,
      this.isLike,
      this.isFavorite,
      this.lastReadChapterId,
      this.logo,
      this.nickName,
      this.stationList,
      this.tagList,
      this.updatedAt,
      this.userId,
      this.firstChapterId});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('authorName', this.authorName)
      ..put('backImg', this.backImg)
      ..put('chapterList', this.chapterList?.map((v) => v.toJson()).toList())
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('classList', this.classList?.map((v) => v.toJson()).toList())
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('domain', this.domain)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeFavorite', this.fakeFavorite)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('info', this.info)
      ..put('isBooking', this.isBooking)
      ..put('isEnd', this.isEnd)
      ..put('isLike', this.isLike)
      ..put('isFavorite', this.isFavorite)
      ..put('lastReadChapterId', this.lastReadChapterId)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('stationList', this.stationList?.map((v) => v.toJson()).toList())
      ..put('tagList', this.tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('firstChapterId', this.firstChapterId);
  }

  ComicsBookModel.fromJson(Map<String, dynamic> json) {
    this.id = json.asString('id');
    this.authorName = json.asString('authorName');
    this.backImg = json.asString('backImg');
    this.chapterList = json.asList<ChapterList>('chapterList',
        (v) => ChapterList.fromJson(Map<String, dynamic>.from(v)));
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.classList = json.asList<ClassList>(
        'classList', (v) => ClassList.fromJson(Map<String, dynamic>.from(v)));
    this.comicsId = json.asInt('comicsId');
    this.comicsTitle = json.asString('comicsTitle');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.domain = json.asString('domain');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeFavorite = json.asInt('fakeFavorite');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.info = json.asString('info');
    this.isBooking = json.asBool('isBooking');
    this.isEnd = json.asBool('isEnd');
    this.isLike = json.asBool('isLike');
    this.isFavorite = json.asBool('isFavorite');
    this.lastReadChapterId = json.asInt('lastReadChapterId');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.stationList = json.asList<StationList>('stationList',
        (v) => StationList.fromJson(Map<String, dynamic>.from(v)));
    this.tagList = json.asList<TagList>(
        'tagList', (v) => TagList.fromJson(Map<String, dynamic>.from(v)));
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
    this.firstChapterId = json.asInt('firstChapterId');
  }

  static ComicsBookModel toBean(Map<String, dynamic> json) =>
      ComicsBookModel.fromJson(json);
}

class ChapterList {
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  String? createdAt;
  int? fakeWatchTimes;
  int? fakeLikes;
  bool? isLike;

  ChapterList({
    this.chapterId,
    this.isLike,
    this.chapterNum,
    this.chapterTitle,
    this.comicsId,
    this.coverImg,
    this.createdAt,
    this.fakeWatchTimes,
    this.fakeLikes,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('chapterId', this.chapterId)
      ..put('chapterNum', this.chapterNum)
      ..put('chapterTitle', this.chapterTitle)
      ..put('isLike', this.isLike)
      ..put('comicsId', this.comicsId)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('fakeLikes', this.fakeLikes);
  }

  ChapterList.fromJson(Map<String, dynamic> json) {
    this.chapterId = json.asInt('chapterId');
    this.isLike = json.asBool('isLike');
    this.chapterNum = json.asInt('chapterNum');
    this.chapterTitle = json.asString('chapterTitle');
    this.comicsId = json.asInt('comicsId');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.fakeLikes = json.asInt('fakeLikes');
  }
}

class ClassList {
  int? classId;
  String? title;

  ClassList({
    this.classId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classId', this.classId)
      ..put('title', this.title);
  }

  ClassList.fromJson(Map<String, dynamic> json) {
    this.classId = json.asInt('classId');
    this.title = json.asString('title');
  }
}

class StationList {
  int? stationId;
  String? stationName;

  StationList({
    this.stationId,
    this.stationName,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('stationId', this.stationId)
      ..put('stationName', this.stationName);
  }

  StationList.fromJson(Map<String, dynamic> json) {
    this.stationId = json.asInt('stationId');
    this.stationName = json.asString('stationName');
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
