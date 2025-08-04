import 'package:json2dart_safe/json2dart.dart';

class LuckBagModel {
  String? createdAt;
  String? id;
  int? prizeId;
  String? prizeName;
  int? prizeType;
  int? sendNum;
  bool? status;
  String? updatedAt;

  LuckBagModel({
    createdAt,
    id,
    prizeId,
    prizeName,
    prizeType,
    sendNum,
    status,
    updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('createdAt', createdAt)
      ..put('id', id)
      ..put('prizeId', prizeId)
      ..put('prizeName', prizeName)
      ..put('prizeType', prizeType)
      ..put('sendNum', sendNum)
      ..put('status', status)
      ..put('updatedAt', updatedAt);
  }

  LuckBagModel.fromJson(Map<String, dynamic> json) {
    createdAt = json.asString('createdAt');
    id = json.asString('id');
    prizeId = json.asInt('prizeId');
    prizeName = json.asString('prizeName');
    prizeType = json.asInt('prizeType');
    sendNum = json.asInt('sendNum');
    status = json.asBool('status');
    updatedAt = json.asString('updatedAt');
  }

  static LuckBagModel toBean(Map<String, dynamic> json) =>
      LuckBagModel.fromJson(json);

  @override
  String toString() {
    return 'LuckBagModel{createdAt: $createdAt, id: $id, prizeId: $prizeId, prizeName: $prizeName, prizeType: $prizeType, sendNum: $sendNum, status: $status, updatedAt: $updatedAt}';
  }
}
