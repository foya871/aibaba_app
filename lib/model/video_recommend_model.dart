import 'package:aibaba_app/model/video_base_model.dart';

class VideoRecommendResponse {
  int code;
  String msg;
  VideoRecommendData data;

  VideoRecommendResponse({
    required this.code,
    required this.msg,
    required this.data,
  });

  factory VideoRecommendResponse.fromJson(Map<String, dynamic> json) {
    return VideoRecommendResponse(
      code: json['code'] as int,
      msg: json['msg'] as String,
      data: VideoRecommendData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }
}

class VideoRecommendData {
  List<VideoDateGroup> data;
  String domain;

  VideoRecommendData({
    required this.data,
    required this.domain,
  });

  factory VideoRecommendData.fromJson(Map<String, dynamic> json) {
    return VideoRecommendData(
      data: (json['data'] as List<dynamic>)
          .map((e) => VideoDateGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
      domain: json['domain'] as String,
    );
  }
}

class VideoDateGroup {
  String dateStr;
  List<VideoBaseModel> videoList;

  VideoDateGroup({
    required this.dateStr,
    required this.videoList,
  });

  factory VideoDateGroup.fromJson(Map<String, dynamic> json) {
    return VideoDateGroup(
      dateStr: json['dateStr'] as String,
      videoList: (json['videoList'] as List<dynamic>)
          .map((e) => VideoBaseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
