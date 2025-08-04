import 'package:json2dart_safe/json2dart.dart';

class PortrayPictureModel {
  int? portrayPicId;
  String? title;
  String? coverImg;
  int? imgNum;
  int? picType;
  int? price;

  PortrayPictureModel({
    portrayPicId,
    title,
    coverImg,
    imgNum,
    picType,
    price,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('portrayPicId', portrayPicId)
      ..put('title', title)
      ..put('coverImg', coverImg)
      ..put('imgNum', imgNum)
      ..put('picType', picType)
      ..put('price', price);
  }

  PortrayPictureModel.fromJson(Map<String, dynamic> json) {
    portrayPicId = json.asInt('portrayPicId');
    title = json.asString('title');
    coverImg = json.asString('coverImg');
    imgNum = json.asInt('imgNum');
    picType = json.asInt('picType');
    price = json.asInt('price');
  }

  static PortrayPictureModel toBean(Map<String, dynamic> json) =>
      PortrayPictureModel.fromJson(json);
}
