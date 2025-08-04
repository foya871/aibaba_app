import 'package:aibaba_app/components/pay/model/gold_model.dart';
import 'package:aibaba_app/components/pay/model/vip_model.dart';
import 'package:aibaba_app/components/pay/pay_enum.dart';
import 'package:aibaba_app/components/pay/pay_page.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VipWalletPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();

  late TabController tabController;
  List<Tab> tabs = const [Tab(text: '会员中心'), Tab(text: '金币充值')];

  int tabIndex = 0;

  RxList<VipModel> vipList = <VipModel>[].obs;
  Rx<VipModel> currentVipModel = VipModel().obs;
  RxList<RightsDesc> currentVipDesc = <RightsDesc>[].obs;

  RxList<GoldModel> goldList = <GoldModel>[].obs;
  Rx<GoldModel> currentGoldModel = GoldModel().obs;

  @override
  void onInit() {
    tabIndex = Get.arguments ?? 0;
    tabController =
        TabController(length: tabs.length, vsync: this, initialIndex: tabIndex);
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    userService.updateAPIAssetsInfo();
    _getVipCards();
  }

  _getVipCards() async {
    Api.getVipGoldCards().then((response) {
      if (response != null) {
        vipList.assignAll(response.vipCardList ?? []);
        if (vipList.isNotEmpty) {
          currentVipModel.value = vipList.first;
          currentVipDesc.assignAll(currentVipModel.value.desc ?? []);
          // startTimer();
        }
        goldList.assignAll(response.goldVipList ?? []);
        if (goldList.isNotEmpty) {
          currentGoldModel.value = goldList.first;
        }
      }
    });
  }

  startPay() {
    Get.bottomSheet(
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      tabController.index == 0
          ? PayPage(
              amount: (currentVipModel.value.disPrice ?? 0).toDouble(),
              payId: currentVipModel.value.cardId ?? 0,
              purType: PurTypeEnum.vip,
              payType: currentVipModel.value.types ?? [],
            )
          : PayPage(
              amount: (currentGoldModel.value.price ?? 0).toDouble(),
              payId: currentGoldModel.value.goldId ?? 0,
              purType: PurTypeEnum.gold,
              payType: currentGoldModel.value.types ?? [],
            ),
    );
  }
}
