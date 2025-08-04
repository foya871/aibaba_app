import 'dart:async';

import '../../../http/api/api.dart';

abstract interface class ShortVideoPlayerRemoteApi {
  Future<List<int>?> getVideos(int page, int pageSize);

  bool isLastPage(List<int> data, int pageSize);
}

class ShortVideoRecommendApi implements ShortVideoPlayerRemoteApi {
  const ShortVideoRecommendApi();
  @override
  Future<List<int>?> getVideos(int page, int pageSize) async {
    return Api.getRecommendVideo(page: page, pageSize: pageSize);
  }

  @override
  bool isLastPage(List<int> data, int pageSize) => data.length < pageSize;
}

class ShortVideoDiscoverApi implements ShortVideoPlayerRemoteApi {
  final int classifyId;

  ShortVideoDiscoverApi(this.classifyId);

  @override
  Future<List<int>?> getVideos(int page, int pageSize) async {
    return Api.getVideoFindList(classifyId);
  }

  @override
  bool isLastPage(List<int> data, int pageSize) => data.isEmpty;
}
