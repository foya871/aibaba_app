import 'package:get/get.dart';
import 'package:aibaba_app/views/douyin/discover/dou_yin_discover_bindings.dart';
import 'package:aibaba_app/views/douyin/dou_yin_page_controller.dart';
import 'package:aibaba_app/views/douyin/short_video_player/short_video_player_page_bindings.dart';

class DouYinPageBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DouYinPageController());
    ShortVideoPlayerPageBindings().dependencies();
    DouYinDiscvoerBindings().dependencies();
  }
}
