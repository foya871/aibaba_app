import 'package:json2dart_safe/json2dart.dart';

class CollectionModel{
  int? buyerId;
  String? buyerNickName;
  String? collectionCoverImg;
  int? collectionId;
  String? collectionName;
  String? createdAt;
  double? gold;
  String? id;
  String? tradeNo;
  String? updatedAt;

  CollectionModel({this.buyerId,this.buyerNickName,this.collectionCoverImg,this.collectionId,this.collectionName,this.createdAt,this.gold,this.id,this.tradeNo,this.updatedAt,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('buyerId',this.buyerId)
      ..put('buyerNickName',this.buyerNickName)
      ..put('collectionCoverImg',this.collectionCoverImg)
      ..put('collectionId',this.collectionId)
      ..put('collectionName',this.collectionName)
      ..put('createdAt',this.createdAt)
      ..put('gold',this.gold)
      ..put('id',this.id)
      ..put('tradeNo',this.tradeNo)
      ..put('updatedAt',this.updatedAt);
  }

  CollectionModel.fromJson(Map<String, dynamic> json) {
    this.buyerId=json.asInt('buyerId');
    this.buyerNickName=json.asString('buyerNickName');
    this.collectionCoverImg=json.asString('collectionCoverImg');
    this.collectionId=json.asInt('collectionId');
    this.collectionName=json.asString('collectionName');
    this.createdAt=json.asString('createdAt');
    this.gold=json.asDouble('gold');
    this.id=json.asString('id');
    this.tradeNo=json.asString('tradeNo');
    this.updatedAt=json.asString('updatedAt');
  }

  static CollectionModel toBean(Map<String, dynamic> json) => CollectionModel.fromJson(json);
}