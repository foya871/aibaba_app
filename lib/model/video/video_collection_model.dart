import 'package:json2dart_safe/json2dart.dart';

class VideoCollectionModel{
  int? videoId;
  String? title;
  List<String>? coverImg;
  int? videoMark;
  String? reviewDate;

  VideoCollectionModel({videoId,title,coverImg,videoMark,reviewDate,});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('videoId',videoId)
      ..put('title',title)
      ..put('coverImg',coverImg)
      ..put('videoMark',videoMark)
      ..put('reviewDate',reviewDate);
  }

  VideoCollectionModel.fromJson(Map<String, dynamic> json) {
    videoId=json.asInt('videoId');
    title=json.asString('title');
    coverImg=json.asList<String>('coverImg',null);
    videoMark=json.asInt('videoMark');
    reviewDate=json.asString('reviewDate');
  }

  static VideoCollectionModel toBean(Map<String, dynamic> json) => VideoCollectionModel.fromJson(json);
}