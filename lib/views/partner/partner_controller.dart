import 'package:aibaba_app/components/ad/ad_info_model.dart';
import 'package:aibaba_app/services/app_service.dart';
import 'package:aibaba_app/utils/ad_jump.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../http/api/api.dart';
import 'partner_list_controller.dart';

class PartnerController extends GetxController
    with GetSingleTickerProviderStateMixin {
  TabController? tabController;

  List<AdStations> get classifyList =>
      Get.find<AppService>().partnerClassifyList;

  RxString official = ''.obs;
  @override
  void onInit() {
    if (classifyList.isNotEmpty) {
      for (final classify in classifyList) {
        ///注入
        Get.put(
          PartnerListController(classifyName: classify),
          tag: '${classify.stationId}',
        );
      }
      tabController = TabController(length: classifyList.length, vsync: this);
    }

    _fetchOfficial();
    super.onInit();
  }

  _fetchOfficial() async {
    final resp = await Api.getContact();
    if (resp.isNotEmpty) official.value = resp;
  }

  void jump2Official() async {
    if (official.value.isEmpty) {
      ///retry
      await _fetchOfficial();
      _jump2ContactOfficial();
      return;
    } else {
      ///
      _jump2ContactOfficial();
    }
  }

  void _jump2ContactOfficial() => jumpExternalAddress(official.value, null);

  @override
  void onClose() {
    tabController?.dispose();
    super.onClose();
  }
}
