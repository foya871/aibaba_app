import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/community/community_topic_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TopicDetailPageController extends GetxController
    with GetTickerProviderStateMixin{
  var topic = ''.obs;
  var communityTopic = CommunityTopicModel.fromJson({}).obs;
  late TabController tabController;

  @override
  void onInit() {
    tabController = TabController(length: 5, vsync: this);
    super.onInit();
    if (Get.parameters.isNotEmpty) {
      topic.value = Get.parameters['topic'] ?? '';
      getTopicInfo(topic.value);
    }
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  Future getTopicInfo(String topic) async {
    final result = await Api.getTopicInfo(
      topic: topic,
    );

    if (result != null) {
      communityTopic.value = result;
    }
  }
}
