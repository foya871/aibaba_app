import 'package:json2dart_safe/json2dart.dart';

class PortrayCellModel{
  int? portrayPicId;
  String? title;
  String? coverImg;
  int? imgNum;
  int? picType;
  int? price;

  PortrayCellModel({portrayPicId,title,coverImg,imgNum,picType,price,});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('portrayPicId',portrayPicId)
      ..put('title',title)
      ..put('coverImg',coverImg)
      ..put('imgNum',imgNum)
      ..put('picType',picType)
      ..put('price',price);
  }

  PortrayCellModel.fromJson(Map<String, dynamic> json) {
    portrayPicId=json.asInt('portrayPicId');
    title=json.asString('title');
    coverImg=json.asString('coverImg');
    imgNum=json.asInt('imgNum');
    picType=json.asInt('picType');
    price=json.asInt('price');
  }

  static PortrayCellModel toBean(dynamic json) =>
      PortrayCellModel.fromJson(json);
}