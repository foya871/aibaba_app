import 'package:json2dart_safe/json2dart.dart';

/**
 * chapterNewNum	integer($int32)
    最新章节数

    coverImg	string
    封面

    end	boolean
    完结/连载

    feeType	integer($int32)
    费用类型：0-免费 1-VIP 2-付费

    fictionId	integer($int64)
    小说id

    fictionSpace	integer($int32)
    小说篇幅：1、长篇小说 2、短篇小说

    fictionTitle	string
    标题

    price	number
    单价
 */
class NovelList{
  int? chapterNewNum;
  String? coverImg;
  bool? end;
  int? feeType;
  int? fictionId;
  int? fictionSpace;
  String? fictionTitle;
  int? price;
  String? updatedAt;

  NovelList({this.chapterNewNum,this.coverImg,this.end,this.feeType,this.fictionId,this.fictionSpace,this.fictionTitle,this.price,this.updatedAt,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('chapterNewNum',this.chapterNewNum)
      ..put('coverImg',this.coverImg)
      ..put('end',this.end)
      ..put('feeType',this.feeType)
      ..put('fictionId',this.fictionId)
      ..put('fictionSpace',this.fictionSpace)
      ..put('fictionTitle',this.fictionTitle)
      ..put('price',this.price)
      ..put('updatedAt',this.updatedAt);
  }

NovelList.fromJson(Map<String, dynamic> json) {
    this.chapterNewNum=json.asInt('chapterNewNum');
    this.coverImg=json.asString('coverImg');
    this.end=json.asBool('end');
    this.feeType=json.asInt('feeType');
    this.fictionId=json.asInt('fictionId');
    this.fictionSpace=json.asInt('fictionSpace');
    this.fictionTitle=json.asString('fictionTitle');
    this.price=json.asInt('price');
    this.updatedAt=json.asString('updatedAt');
  }

static NovelList toBean(Map<String, dynamic> json) => NovelList.fromJson(json);
}