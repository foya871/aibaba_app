import 'package:json2dart_safe/json2dart.dart';

class CommentSendModel {
  String? content;
  int? gossipId;
  String? img;
  int? parentId;
  int? topId;
  int? dynamicId;
  int? comicsId;
  int? fictionId;
  int? gameId;
  int? videoId;

  CommentSendModel({
    this.content,
    this.gossipId,
    this.img,
    this.parentId,
    this.topId,
    this.dynamicId,
    this.comicsId,
    this.fictionId,
    this.gameId,
    this.videoId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('content', content)
      ..put('gossipId', gossipId)
      ..put('img', img)
      ..put('parentId', parentId)
      ..put('topId', topId)
      ..put('dynamicId', dynamicId)
      ..put('fictionId', fictionId)
      ..put('gameId', gameId)
      ..put('comicsId', comicsId)
      ..put('videoId', videoId);
  }

  CommentSendModel.fromJson(Map<String, dynamic> json) {
    content = json.asString('content');
    gossipId = json.asInt('gossipId');
    img = json.asString('img');
    parentId = json.asInt('parentId');
    topId = json.asInt('topId');
    dynamicId = json.asInt('dynamicId');
    comicsId = json.asInt('comicsId');
    gameId = json.asInt('gameId');
    fictionId = json.asInt('fictionId');
    videoId = json.asInt('videoId');
  }

  static CommentSendModel toBean(Map<String, dynamic> json) =>
      CommentSendModel.fromJson(json);
}
