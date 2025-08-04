import 'package:aibaba_app/model/mine/official_community_model.dart';
import 'package:get/get.dart';

import '../../../http/api/api.dart';
import '../../../model/mine/permanent_address_model.dart';

class BusinessPageController extends GetxController {
  ///交流群
  RxList<OfficialCommunityModel> officialGroup = <OfficialCommunityModel>[].obs;

  ///商务合作
  RxList<OfficialCommunityModel> businessCooperation =
      <OfficialCommunityModel>[].obs;

  ///自己APP包名
  RxList<OfficialCommunityModel> appInfo = <OfficialCommunityModel>[].obs;

  ///永久网址
  RxList<PermanentAddressModel> permanentAddressDomain =
      <PermanentAddressModel>[].obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getOfficialGroup();
    getPermanentAddress();
  }

  getOfficialGroup() {
    Api.getOfficialGroup().then((response) {
      if (response.isNotEmpty) {
        for (var element in response) {
          if (element.type == 1) {
            officialGroup.add(element);
          } else if (element.type == 2) {
            businessCooperation.add(element);
          } else if (element.type == 5) {
            appInfo.add(element);
          }
        }
      }
    });
  }

  getPermanentAddress() {
    Api.getPermanentAddress().then((response) {
      if (response.isNotEmpty) {
        permanentAddressDomain.assignAll(response);
      }
    });
  }
}
