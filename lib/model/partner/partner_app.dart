import 'package:json2dart_safe/json2dart.dart';

class PartnerAppModel {
  String? id;
  List<int>? classifyId;
  String? name;
  String? desc;
  String? icon;
  String? link;
  int? sortNum;
  bool? isOpen;
  int? clickNum;
  String? startTime;
  String? stopTime;
  String? remove;
  String? createdAt;
  String? updatedAt;

  PartnerAppModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    classifyId = json.asList<int>('classifyId', null);
    name = json.asString('name');
    icon = json.asString('icon');
    desc = json.asString('desc');
    link = json.asString('link');
    sortNum = json.asInt('sortNum');
    isOpen = json.asBool('isOpen');
    clickNum = json.asInt('clickNum');
    startTime = json.asString('startTime');
    stopTime = json.asString('stopTime');
    remove = json.asString('remove');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
  }

  static PartnerAppModel toBean(Map<String, dynamic> json) =>
      PartnerAppModel.fromJson(json);
}
