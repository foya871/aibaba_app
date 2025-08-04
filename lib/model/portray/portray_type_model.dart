import 'package:json2dart_safe/json2dart.dart';

class PortrayTypeModel {
  int? classId;
  String? title;

  PortrayTypeModel.add(String this.title);

  PortrayTypeModel({
    classId,
    title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classId', classId)
      ..put('title', title);
  }

  PortrayTypeModel.fromJson(Map<String, dynamic> json) {
    classId = json.asInt('classId');
    title = json.asString('title');
  }

  static PortrayTypeModel toBean(Map<String, dynamic> json) =>
      PortrayTypeModel.fromJson(json);
}
