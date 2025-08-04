import 'dart:ui';

import 'package:aibaba_app/components/diolog/dialog.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/ad_jump.dart';
import 'package:aibaba_app/utils/android_dynamic_icon_utils.dart';

import 'package:get/get.dart';

import '../../components/ad/ad_enum.dart';
import '../../components/ad/ad_info_model.dart';
import '../../components/ad/ad_utils.dart';
import '../../services/user_service.dart';

class MinePageController extends GetxController {
  final userService = Get.find<UserService>();
  var isHaveAccount = false.obs;
  List<(String, String)> list1 = [
    (AppImagePath.mine_icon_top_1, '购买记录'),
    (AppImagePath.mine_icon_top_2, '我的喜欢'),
    (AppImagePath.mine_icon_top_3, '观看记录'),
    (AppImagePath.mine_icon_top_4, '下载记录'),
  ];

  List<(String, String, String)> desktops = [
    (AppImagePath.mine_desktop_icon_1, '咸鱼', "IconOne"),
    (AppImagePath.mine_desktop_icon_2, 'Excel', "IconTwo"),
    (AppImagePath.mine_desktop_icon_3, '邮箱', "IconThree"),
    (AppImagePath.mine_desktop_icon_4, '翻译', "IconFour"),
    (AppImagePath.mine_desktop_icon_5, '抖音', "IconFive"),
    (AppImagePath.mine_desktop_icon_6, '微博', "IconSix"),
    (AppImagePath.mine_desktop_icon_7, '淘宝', "IconSeven"),
  ];

  List<(String, String)> list2 = [
    (AppImagePath.mine_icon_bottom_1, '个人中心'),
    (AppImagePath.mine_icon_bottom_2, '我的关注'),
    (AppImagePath.mine_icon_bottom_3, '领取兑换'),
    (AppImagePath.mine_icon_bottom_4, '我的作品'),
    (AppImagePath.mine_icon_bottom_5, '在线客服'),
    (AppImagePath.mine_icon_bottom_6, '商务合作'),
  ];

  @override
  void onInit() {
    getIsHaveAccount();
    if (GetPlatform.isAndroid) {
      AndroidDynamicIconUtils().initialize(desktops.map((e) => e.$3).toList());
    }
    super.onInit();
  }

  getIsHaveAccount() {
    return isHaveAccount.value = userService.user.account != null &&
        userService.user.account!.isNotEmpty;
  }

  onClick(String title) async {
    switch (title) {
      case '登录':
      case '切换登录':
        await Get.toNamed(Routes.mineLoginRegister,
            arguments: isHaveAccount.value);
        getIsHaveAccount();
        break;
      case '编辑资料':
        Get.toNamed(Routes.mineEdit);
        break;
      case '购买记录':
        Get.toNamed(Routes.minePurchase);
        break;
      case '我的喜欢':
        Get.toNamed(Routes.mineLike);
        break;
      case '观看记录':
        Get.toNamed(Routes.mineHistory);
        break;
      case '下载记录':
        Get.toNamed(Routes.mineDownload);
        break;
      case 'VIP会员':
        Get.toVip();
        break;
      case '金币充值':
        Get.toWallet();
        break;
      case '分享':
        Get.toShare();
        break;
      case '个人中心':
        Get.toBloggerDetail(userId: userService.user.userId ?? 0);
        break;
      case '我的关注':
        Get.toNamed(Routes.mineFollow);
        break;
      case '领取兑换':
        Get.toNamed(Routes.mineExchange);
        break;
      case '我的作品':
        Get.toNamed(Routes.minePublish);
        break;
      case '在线客服':
        kOnLineService();
        break;
      case '商务合作':
        Get.toNamed(Routes.mineBusiness);
        break;
      default:
        break;
    }
  }

  onClickDesktopIcon((String, String, String) item) async {
    showAlertDialog(Get.context!,
        title: "更换桌面图标",
        message: "是否更换桌面图标为 ${item.$2}?\n"
            "确定后，请等待1分钟左右，回到(不是退出)手机主页等待图标生效。\n"
            "部分机型首次会出现两个启动图标，再次切换其他图标即可。",
        messageMaxLines: 8,
        messageTextAlign: TextAlign.start,
        messageSpecifyText: [item.$2, '(不是退出)', '首次', '两个', '切换其他图标'],
        leftText: "取消",
        rightText: "确定", onRightButton: () async {
      dismiss();
      await AndroidDynamicIconUtils().changeIcon(item.$3);
    });
  }
}
