import 'package:aibaba_app/components/diolog/loading/loading_view.dart';
import 'package:aibaba_app/components/easy_toast.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/community/community_release_model.dart';
import 'package:aibaba_app/model/community/community_topic_model.dart';
import 'package:aibaba_app/model/community/community_video_model.dart';
import 'package:aibaba_app/views/community/widget/debounce_click.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommunityReleasePageController extends GetxController {
  var communityRelease = CommunityReleaseModel.fromJson({}).obs;
  var video = CommunityVideoModel.fromJson({}).obs;
  var topics = <CommunityTopicModel>[].obs;
  var isSubmit = false.obs;

  TextEditingController titleEditingController = TextEditingController();
  FocusNode titleFocusNode = FocusNode();

  TextEditingController contentEditingController = TextEditingController();
  FocusNode focusNode = FocusNode();
  final int maxLength = 500;

  final debounceClick = DebounceClick(milliseconds: 1000);

  @override
  void onInit() {
    super.onInit();
    titleEditingController.addListener(() {
      checkSubmit();
    });
  }

  @override
  void onClose() {
    titleFocusNode.dispose();
    titleEditingController.dispose();
    focusNode.dispose();
    contentEditingController.dispose();
    super.onClose();
  }

  Future checkSubmit() async {
    if (titleEditingController.text.isNotEmpty &&
        topics.isNotEmpty &&
        (communityRelease.value.images != null &&
            communityRelease.value.images!.isNotEmpty)) {
      isSubmit.value = true;
    } else {
      isSubmit.value = false;
    }
  }

  Future addTopic(List<CommunityTopicModel> list) async {
    topics.value = list;

    var communityTopics = <String>[];
    for (int i = 0; i < list.length; i++) {
      if (list[i].name!.isNotEmpty) {
        communityTopics.add(list[i].name ?? '');
      }
    }
    communityRelease.value.topics = communityTopics;
    checkSubmit();
  }

  Future addImages(List<String> images) async {
    communityRelease.value.images = images;
    checkSubmit();
  }

  Future addVideo(Map map) async {
    video.value.id = map["id"];
    video.value.playTime = map["playTime"];
    video.value.videoUrl = map["uri"];
    video.value.title = map["title"];
    communityRelease.value.video = video.value;
  }

  Future addVideoImage(List<String> images) async {
    communityRelease.value.images = images;
  }

  Future release() async {
    if (titleEditingController.text.isNotEmpty) {
      communityRelease.value.title = titleEditingController.text;
    }

    if (contentEditingController.text.isNotEmpty) {
      communityRelease.value.contentText = contentEditingController.text;
    }

    debounceClick.run(() async {
      final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.communityRelease(model: communityRelease.value);
        },
      );

      if (result) {
        EasyToast.show('发布成功');
        Get.back();
      }
    });
  }
}
