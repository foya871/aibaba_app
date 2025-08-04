import 'package:aibaba_app/views/mine/business/business_page.dart';
import 'package:aibaba_app/views/mine/business/business_page_controller.dart';
import 'package:aibaba_app/views/mine/download/download_page.dart';
import 'package:aibaba_app/views/mine/download/download_page_controller.dart';
import 'package:aibaba_app/views/mine/edit/edit_page.dart';
import 'package:aibaba_app/views/mine/exchange/exchange_page.dart';
import 'package:aibaba_app/views/mine/exchange/exchange_page_controller.dart';
import 'package:aibaba_app/views/mine/exchange/exchange_record_page.dart';
import 'package:aibaba_app/views/mine/exchange/exchange_record_page_controller.dart';
import 'package:aibaba_app/views/mine/follow/follow_page.dart';
import 'package:aibaba_app/views/mine/follow/follow_page_controller.dart';
import 'package:aibaba_app/views/mine/history/history_page.dart';
import 'package:aibaba_app/views/mine/history/history_page_controller.dart';
import 'package:aibaba_app/views/mine/login_register/login_register_page.dart';
import 'package:aibaba_app/views/mine/publish/publish_page.dart';
import 'package:aibaba_app/views/mine/purchase/purchase_page.dart';
import 'package:aibaba_app/views/mine/user_home/user_home_page.dart';
import 'package:aibaba_app/views/mine/user_home/user_home_page_controller.dart';
import 'package:aibaba_app/views/mine/vip_wallet/recharge_record/recharge_record_page.dart';
import 'package:aibaba_app/views/mine/vip_wallet/recharge_record/recharge_record_page_controller.dart';
import 'package:aibaba_app/views/mine/vip_wallet/vip_wallet_page.dart';
import 'package:aibaba_app/views/mine/vip_wallet/withdraw/withdraw_record_page.dart';
import 'package:aibaba_app/views/mine/vip_wallet/withdraw/withdraw_record_page_controller.dart';
import 'package:get/get.dart';

import '../views/mine/edit/edit_page_controller.dart';
import '../views/mine/like/like_page.dart';
import '../views/mine/like/like_page_controller.dart';
import '../views/mine/login_register/login_register_page_controller.dart';
import '../views/mine/publish/publish_page_controller.dart';
import '../views/mine/purchase/purchase_page_controller.dart';
import '../views/mine/share/share_page.dart';
import '../views/mine/share/share_page_controller.dart';
import '../views/mine/vip_wallet/vip_wallet_page_controller.dart';
import '../views/mine/vip_wallet/withdraw/withdraw_page.dart';
import '../views/mine/vip_wallet/withdraw/withdraw_page_controller.dart';
import 'routes.dart';

abstract class MinePage {
  static final mine = [
    ///getPages
    GetPage(
      name: Routes.mineLoginRegister,
      page: () => const LoginRegisterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LoginRegisterPageController());
      }),
    ),

    GetPage(
      name: Routes.mineEdit,
      page: () => const EditPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => EditPageController());
      }),
    ),
    GetPage(
      name: Routes.minePurchase,
      page: () => const PurchasePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PurchasePageController());
      }),
    ),
    GetPage(
      name: Routes.mineLike,
      page: () => const LikePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LikePageController());
      }),
    ),
    GetPage(
      name: Routes.mineHistory,
      page: () => const HistoryPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => HistoryPageController());
      }),
    ),
    GetPage(
      name: Routes.mineDownload,
      page: () => const DownloadPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => DownloadPageController());
      }),
    ),
    GetPage(
      name: Routes.vip,
      page: () => const VipWalletPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => VipWalletPageController());
      }),
    ),
    GetPage(
      name: Routes.mineRechargeRecord,
      page: () => const RechargeRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RechargeRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.withdraw,
      page: () => const WithdrawPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => WithdrawPageController());
      }),
    ),
    GetPage(
      name: Routes.withdrawRecord,
      page: () => const WithdrawRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => WithdrawRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.share,
      page: () => const SharePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SharePageController());
      }),
    ),
    GetPage(
      name: Routes.mineUserHome,
      page: () => const UserHomePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => UserHomePageController());
      }),
    ),
    GetPage(
      name: Routes.mineFollow,
      page: () => const FollowPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => FollowPageController());
      }),
    ),
    GetPage(
      name: Routes.mineExchange,
      page: () => const ExchangePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ExchangePageController());
      }),
    ),
    GetPage(
      name: Routes.mineExchangeRecord,
      page: () => const ExchangeRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ExchangeRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.minePublish,
      page: () => const PublishPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PublishPageController());
      }),
    ),
    GetPage(
      name: Routes.mineBusiness,
      page: () => const BusinessPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => BusinessPageController());
      }),
    ),
  ];
}
