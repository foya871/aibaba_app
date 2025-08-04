import 'package:json2dart_safe/json2dart.dart';

class NovelCategory {
  int? classId;
  String? title;

  NovelCategory({
    this.classId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classId', this.classId)
      ..put('title', this.title);
  }

  NovelCategory.fromJson(Map<String, dynamic> json) {
    this.classId = json.asInt('classId');
    this.title = json.asString('title');
  }

  static NovelCategory toBean(Map<String, dynamic> json) =>
      NovelCategory.fromJson(json);
}
