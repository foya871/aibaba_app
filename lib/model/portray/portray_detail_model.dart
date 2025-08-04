import 'package:json2dart_safe/json2dart.dart';

class PortrayDetailModel {
  int? portrayPicId;
  String? title;
  List<String>? imgList;
  int? imgNum;
  int? modelId;
  String? modelName;
  String? modelLogo;
  bool? attention;
  bool? favorite;
  bool? isLike;
  int? likeNum;
  int? fakeLikeNum;
  int? favoritesNum;
  int? fakeShareNum;
  int? fakeFavoritesNum;
  int? fakeWatchTimes;
  int? downloadNum;

  PortrayDetailModel({
    portrayPicId,
    title,
    imgList,
    imgNum,
    modelId,
    modelName,
    modelLogo,
    attention,
    favorite,
    isLike,
    likeNum,
    fakeLikeNum,
    favoritesNum,
    fakeFavoritesNum,
    fakeWatchTimes,
    downloadNum,
    fakeShareNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('portrayPicId', portrayPicId)
      ..put('title', title)
      ..put('imgList', imgList)
      ..put('imgNum', imgNum)
      ..put('modelId', modelId)
      ..put('modelName', modelName)
      ..put('modelLogo', modelLogo)
      ..put('attention', attention)
      ..put('favorite', favorite)
      ..put('isLike', isLike)
      ..put('likeNum', likeNum)
      ..put('fakeLikeNum', fakeLikeNum)
      ..put('favoritesNum', favoritesNum)
      ..put('fakeShareNum', fakeShareNum)
      ..put('fakeFavoritesNum', fakeFavoritesNum)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('downloadNum', downloadNum)
    ;
  }

  PortrayDetailModel.fromJson(Map<String, dynamic> json) {
    portrayPicId = json.asInt('portrayPicId');
    title = json.asString('title');
    imgList = json.asList<String>('imgList', null);
    imgNum = json.asInt('imgNum');
    modelId = json.asInt('modelId');
    modelName = json.asString('modelName');
    modelLogo = json.asString('modelLogo');
    attention = json.asBool('attention');
    favorite = json.asBool('favorite');
    isLike = json.asBool('isLike');
    likeNum = json.asInt('likeNum');
    fakeLikeNum = json.asInt('fakeLikeNum');
    favoritesNum = json.asInt('favoritesNum');
    fakeFavoritesNum = json.asInt('fakeFavoritesNum');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    downloadNum = json.asInt('downloadNum');
    fakeShareNum = json.asInt('fakeShareNum');
  }

  static PortrayDetailModel toBean(Map<String, dynamic> json) =>
      PortrayDetailModel.fromJson(json);
}
