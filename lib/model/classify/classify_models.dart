import 'package:json2dart_safe/json2dart.dart';

import '../../utils/enum.dart';

/// tab分类
class ClassifyModel {
  int classifyId;
  String classifyTitle;
  String createdAt;

  ShiPinClassifyType type;
  String updatedAt;

  bool get isShort => type == ShiPinClassifyTypeEnum.short;

  ClassifyModel.fromJson(Map<String, dynamic> json)
      : classifyId = json.asInt('classifyId'),
        classifyTitle = json.asString('classifyTitle'),
        createdAt = json.asString('createdAt'),
        type = json.asInt('type'),
        updatedAt = json.asString('updatedAt');
}
