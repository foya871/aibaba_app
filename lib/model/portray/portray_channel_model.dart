import 'package:aibaba_app/model/portray/portray_cell_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class PortrayChannelModel {
  int? stationId;
  String? stationName;
  int? type;
  int? sortNum;
  List<PortrayCellModel>? portrayList;

  PortrayChannelModel({
    this.stationId,
    this.stationName,
    this.type,
    this.sortNum,
    this.portrayList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('stationId', stationId)
      ..put('stationName', stationName)
      ..put('type', type)
      ..put('sortNum', sortNum)
      ..put('sortNum', sortNum)
      ..put('portrayList', portrayList);
  }

  PortrayChannelModel.fromJson(Map<String, dynamic> json) {
    stationId = json.asInt('stationId');
    stationName = json.asString('stationName');
    type = json.asInt('type');
    sortNum = json.asInt('sortNum');
    portrayList =
        json.asList<PortrayCellModel>('portrayList', PortrayCellModel.toBean);
  }

  static PortrayChannelModel toBean(Map<String, dynamic> json) =>
      PortrayChannelModel.fromJson(json);
}
