/*
 * @Author: wangdazhuang
 * @Date: 2025-03-11 17:00:58
 * @LastEditTime: 2025-03-15 11:48:20
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /aibaba_app/lib/services/app_service.dart
 */
import 'dart:async';

import 'package:aibaba_app/components/ad/ad_info_model.dart';
import 'package:get/get.dart';
import '../http/api/api.dart';
import '../model/classify/classify_models.dart';
import 'user_service.dart';

class AppService extends GetxService {
  ClassifyModel? forbiddenClassify;

  bool get hasForbidden => forbiddenClassify != null;

  List<AdStations> partnerClassifyList = [];
  // <error>
  Completer<Object?> networkInitCompleter = Completer();

  Future<Object?> sendNetworkInitReq() {
    Future.wait([_fetchPartnerClassifyList()]).then((_) {
      if (partnerClassifyList.isEmpty) {
        networkInitCompleter.complete(false);
      } else {
        networkInitCompleter.complete(true);
      }
    }).onError((err, stack) {
      networkInitCompleter.complete(false);
    });
    return networkInitCompleter.future;
  }

  ///合作伙伴分类
  Future<List<AdStations>> _fetchPartnerClassifyList() async {
    final resp = await Api.fetchPartnerClassifyList();
    if (resp.isNotEmpty) {
      partnerClassifyList.assignAll(resp);
    }
    return resp;
  }
}
