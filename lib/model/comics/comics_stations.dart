import 'package:json2dart_safe/json2dart.dart';

class ComicsStations {
  int? categoryId;
  List<CollectionRank>? collectionRank;
  List<ComicsBaseList>? comicsBaseList;
  String? coverImg;
  String? createdAt;
  List<HotRank>? hotRank;
  String? id;
  String? info;
  int? location;
  int? sortNum;
  int? stationId;
  String? stationName;
  bool? status;
  int? type;
  String? updatedAt;
  List<WatchRank>? watchRank;
  int? workNum;

  ComicsStations({
    this.categoryId,
    this.collectionRank,
    this.comicsBaseList,
    this.coverImg,
    this.createdAt,
    this.hotRank,
    this.id,
    this.info,
    this.location,
    this.sortNum,
    this.stationId,
    this.stationName,
    this.status,
    this.type,
    this.updatedAt,
    this.watchRank,
    this.workNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('categoryId', this.categoryId)
      ..put('collectionRank',
          this.collectionRank?.map((v) => v.toJson()).toList())
      ..put('comicsBaseList',
          this.comicsBaseList?.map((v) => v.toJson()).toList())
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('hotRank', this.hotRank?.map((v) => v.toJson()).toList())
      ..put('id', this.id)
      ..put('info', this.info)
      ..put('location', this.location)
      ..put('sortNum', this.sortNum)
      ..put('stationId', this.stationId)
      ..put('stationName', this.stationName)
      ..put('status', this.status)
      ..put('type', this.type)
      ..put('updatedAt', this.updatedAt)
      ..put('watchRank', this.watchRank?.map((v) => v.toJson()).toList())
      ..put('workNum', this.workNum);
  }

  ComicsStations.fromJson(Map<String, dynamic> json) {
    this.categoryId = json.asInt('categoryId');
    this.collectionRank = json.asList<CollectionRank>(
        'collectionRank', (v) => CollectionRank.fromJson(v as Map<String, dynamic>));
    this.comicsBaseList = json.asList<ComicsBaseList>(
        'comicsBaseList', (v) => ComicsBaseList.fromJson(v as Map<String, dynamic>));
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.hotRank = json.asList<HotRank>('hotRank', (v) => HotRank.fromJson(v as Map<String, dynamic>));
    this.id = json.asString('id');
    this.info = json.asString('info');
    this.location = json.asInt('location');
    this.sortNum = json.asInt('sortNum');
    this.stationId = json.asInt('stationId');
    this.stationName = json.asString('stationName');
    this.status = json.asBool('status');
    this.type = json.asInt('type');
    this.updatedAt = json.asString('updatedAt');
    this.watchRank =
        json.asList<WatchRank>('watchRank', (v) => WatchRank.fromJson(v as Map<String, dynamic>));
    this.workNum = json.asInt('workNum');
  }

  static ComicsStations toBean(Map<String, dynamic> json) =>
      ComicsStations.fromJson(json);
}

class Category {
  int? categoryId;
  String? categoryName;

  Category({
    this.categoryId,
    this.categoryName,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('categoryId', this.categoryId)
      ..put('categoryName', this.categoryName);
  }

  Category.fromJson(Map<String, dynamic> json) {
    this.categoryId = json.asInt('categoryId');
    this.categoryName = json.asString('categoryName');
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

class CollectionRank {
  Category? category;
  int? chapterNewNum;
  int? comicsId;
  String? comicsTitle;
  int? commentNum;
  String? coverImg;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? info;
  bool? isEnd;
  List<TagList>? tagList;

  CollectionRank({
    this.category,
    this.chapterNewNum,
    this.comicsId,
    this.comicsTitle,
    this.commentNum,
    this.coverImg,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.info,
    this.isEnd,
    this.tagList,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('category', this.category?.toJson())
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('commentNum', this.commentNum)
      ..put('coverImg', this.coverImg)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('info', this.info)
      ..put('isEnd', this.isEnd)
      ..put('tagList', this.tagList?.map((v) => v.toJson()).toList());
  }

  CollectionRank.fromJson(Map<String, dynamic> json) {
    this.category = json.asBean('category', (v) => Category.fromJson(v as Map<String, dynamic>));
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.comicsId = json.asInt('comicsId');
    this.comicsTitle = json.asString('comicsTitle');
    this.commentNum = json.asInt('commentNum');
    this.coverImg = json.asString('coverImg');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.info = json.asString('info');
    this.isEnd = json.asBool('isEnd');
    this.tagList = json.asList<TagList>('tagList', (v) => TagList.fromJson(v as Map<String, dynamic>));
  }
}

class ComicsBaseList {
  int? chapterNewNum;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  String? id;
  bool? isEnd;

  ComicsBaseList({
    this.chapterNewNum,
    this.comicsId,
    this.comicsTitle,
    this.coverImg,
    this.id,
    this.isEnd,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('coverImg', this.coverImg)
      ..put('id', this.id)
      ..put('isEnd', this.isEnd);
  }

  ComicsBaseList.fromJson(Map<String, dynamic> json) {
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.comicsId = json.asInt('comicsId');
    this.comicsTitle = json.asString('comicsTitle');
    this.coverImg = json.asString('coverImg');
    this.id = json.asString('id');
    this.isEnd = json.asBool('isEnd');
  }
}

class Categoryx {
  int? categoryId;
  String? categoryName;

  Categoryx({
    this.categoryId,
    this.categoryName,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('categoryId', this.categoryId)
      ..put('categoryName', this.categoryName);
  }

  Categoryx.fromJson(Map<String, dynamic> json) {
    this.categoryId = json.asInt('categoryId');
    this.categoryName = json.asString('categoryName');
  }
}

class TagListx {
  int? tagId;
  String? title;

  TagListx({
    this.tagId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('tagId', this.tagId)
      ..put('title', this.title);
  }

  TagListx.fromJson(Map<String, dynamic> json) {
    this.tagId = json.asInt('tagId');
    this.title = json.asString('title');
  }
}

class HotRank {
  Category? category;
  int? chapterNewNum;
  int? comicsId;
  String? comicsTitle;
  int? commentNum;
  String? coverImg;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? info;
  bool? isEnd;
  List<TagList>? tagList;

  HotRank({
    this.category,
    this.chapterNewNum,
    this.comicsId,
    this.comicsTitle,
    this.commentNum,
    this.coverImg,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.info,
    this.isEnd,
    this.tagList,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('category', this.category?.toJson())
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('commentNum', this.commentNum)
      ..put('coverImg', this.coverImg)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('info', this.info)
      ..put('isEnd', this.isEnd)
      ..put('tagList', this.tagList?.map((v) => v.toJson()).toList());
  }

  HotRank.fromJson(Map<String, dynamic> json) {
    this.category = json.asBean('category', (v) => Category.fromJson(v as Map<String, dynamic>));
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.comicsId = json.asInt('comicsId');
    this.comicsTitle = json.asString('comicsTitle');
    this.commentNum = json.asInt('commentNum');
    this.coverImg = json.asString('coverImg');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.info = json.asString('info');
    this.isEnd = json.asBool('isEnd');
    this.tagList = json.asList<TagList>('tagList', (v) => TagList.fromJson(v as Map<String, dynamic>));
  }
}

class Categoryxx {
  int? categoryId;
  String? categoryName;

  Categoryxx({
    this.categoryId,
    this.categoryName,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('categoryId', this.categoryId)
      ..put('categoryName', this.categoryName);
  }

  Categoryxx.fromJson(Map<String, dynamic> json) {
    this.categoryId = json.asInt('categoryId');
    this.categoryName = json.asString('categoryName');
  }
}

class TagListxx {
  int? tagId;
  String? title;

  TagListxx({
    this.tagId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('tagId', this.tagId)
      ..put('title', this.title);
  }

  TagListxx.fromJson(Map<String, dynamic> json) {
    this.tagId = json.asInt('tagId');
    this.title = json.asString('title');
  }
}

class WatchRank {
  Category? category;
  int? chapterNewNum;
  int? comicsId;
  String? comicsTitle;
  int? commentNum;
  String? coverImg;
  int? fakeLikes;
  int? fakeWatchTimes;
  String? info;
  bool? isEnd;
  List<TagList>? tagList;

  WatchRank({
    this.category,
    this.chapterNewNum,
    this.comicsId,
    this.comicsTitle,
    this.commentNum,
    this.coverImg,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.info,
    this.isEnd,
    this.tagList,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('category', this.category?.toJson())
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('commentNum', this.commentNum)
      ..put('coverImg', this.coverImg)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('info', this.info)
      ..put('isEnd', this.isEnd)
      ..put('tagList', this.tagList?.map((v) => v.toJson()).toList());
  }

  WatchRank.fromJson(Map<String, dynamic> json) {
    this.category = json.asBean('category', (v) => Category.fromJson(v as Map<String, dynamic>));
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.comicsId = json.asInt('comicsId');
    this.comicsTitle = json.asString('comicsTitle');
    this.commentNum = json.asInt('commentNum');
    this.coverImg = json.asString('coverImg');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.info = json.asString('info');
    this.isEnd = json.asBool('isEnd');
    this.tagList = json.asList<TagList>('tagList', (v) => TagList.fromJson(v as Map<String, dynamic>));
  }
}
