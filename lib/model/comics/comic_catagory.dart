import 'package:json2dart_safe/json2dart.dart';

class ComicCategory{
  int? categoryId;
  String? categoryName;
  int? classMark;
  String? createdAt;
  String? id;
  int? sortNum;
  int? status;
  int? type;
  String? updatedAt;

  ComicCategory({this.categoryId,this.categoryName,this.classMark,this.createdAt,this.id,this.sortNum,this.status,this.type,this.updatedAt,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('categoryId',this.categoryId)
      ..put('categoryName',this.categoryName)
      ..put('classMark',this.classMark)
      ..put('createdAt',this.createdAt)
      ..put('id',this.id)
      ..put('sortNum',this.sortNum)
      ..put('status',this.status)
      ..put('type',this.type)
      ..put('updatedAt',this.updatedAt);
  }

  ComicCategory.fromJson(Map<String, dynamic> json) {
    this.categoryId=json.asInt('categoryId');
    this.categoryName=json.asString('categoryName');
    this.classMark=json.asInt('classMark');
    this.createdAt=json.asString('createdAt');
    this.id=json.asString('id');
    this.sortNum=json.asInt('sortNum');
    this.status=json.asInt('status');
    this.type=json.asInt('type');
    this.updatedAt=json.asString('updatedAt');
  }

  static ComicCategory toBean(Map<String, dynamic> json) => ComicCategory.fromJson(json);
}