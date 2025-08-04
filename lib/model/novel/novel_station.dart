import 'package:json2dart_safe/json2dart.dart';

class NovelStation{
  String? createdAt;
  String? id;
  String? info;
  bool? recommend;
  int? sortNum;
  int? stationId;
  String? stationName;
  int? type;
  String? updatedAt;
  int? workNum;

  NovelStation({this.createdAt,this.id,this.info,this.recommend,this.sortNum,this.stationId,this.stationName,this.type,this.updatedAt,this.workNum,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('createdAt',this.createdAt)
      ..put('id',this.id)
      ..put('info',this.info)
      ..put('recommend',this.recommend)
      ..put('sortNum',this.sortNum)
      ..put('stationId',this.stationId)
      ..put('stationName',this.stationName)
      ..put('type',this.type)
      ..put('updatedAt',this.updatedAt)
      ..put('workNum',this.workNum);
  }

  NovelStation.fromJson(Map<String, dynamic> json) {
    this.createdAt=json.asString('createdAt');
    this.id=json.asString('id');
    this.info=json.asString('info');
    this.recommend=json.asBool('recommend');
    this.sortNum=json.asInt('sortNum');
    this.stationId=json.asInt('stationId');
    this.stationName=json.asString('stationName');
    this.type=json.asInt('type');
    this.updatedAt=json.asString('updatedAt');
    this.workNum=json.asInt('workNum');
  }

  static NovelStation toBean(Map<String, dynamic> json) => NovelStation.fromJson(json);
}