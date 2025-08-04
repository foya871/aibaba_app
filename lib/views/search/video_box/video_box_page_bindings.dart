import 'package:aibaba_app/views/search/video_box/video_box_page_controller.dart';
import 'package:get/get.dart';

class VideoBoxPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VideoBoxPageController());
  }
}
