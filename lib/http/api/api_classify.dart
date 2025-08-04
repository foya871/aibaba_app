/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2025-02-18 15:15:02
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /aibaba_app/lib/http/api/api_classify.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiClassify on _Api {
  /// classify的列表
  Future<List<ClassifyModel>?> fetchShiPinClasifyList() =>
      _fetchClassifyList(ShiPinClassifyTypeEnum.long);

  // 短视频
  Future<List<ClassifyModel>?> fetchShortClasifyList() =>
      _fetchClassifyList(ShiPinClassifyTypeEnum.short);

  Future<List<ClassifyModel>?> _fetchClassifyList(int classifyType) async {
    try {
      final resp = await httpInstance.get<ClassifyModel>(
        url: 'video/classifyList',
        queryMap: {
          'classifyType': classifyType, //1-长视频 2-短视频
        },
        complete: ClassifyModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 获取classify下的频道
  Future<List<StationModel>?> fetchStationsByClassifyId({
    required int classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<StationModel>(
        url: 'video/list',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: StationModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 查询视频分类
  Future<List<VideoBaseModel>?> fetchVideosByClassify({
    int? classifyId,
    required int page,
    required int pageSize,
    VideoSortType? sortType,
    List<int>? tagsId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/getByClassify',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
          'tagsId': tagsId,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 查询标签视频列表
  Future<List<VideoBaseModel>?> fetchVideosByTag({
    required String? tagTitle,
    required int type,
    int? collectionId,
    int? zoneId,
    required int videoMark,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryVideos',
        queryMap: {
          'tagsTitle': tagTitle,
          'collectionId': collectionId,
          'videoMark': videoMark,
          'sortType': type,
          'zoneId': zoneId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 查询标签视频列表

  ///合集列表 sortType 1-最多观看 2-近期上传 3-销量最高
  Future<List<CollectionItem>> bloggerCollection({
    required int sortType,
    required int page,
    required int pageSize,
    bool? isRecommend,
  }) async {
    try {
      final resp = await httpInstance.get<CollectionItem>(
        url: 'bloggerCollection/getList',
        queryMap: {
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize,
          'isRecommend': isRecommend,
        },
        complete: CollectionItem.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///购买合集列表
  Future<List<CollectionItem>?> fetchBuyCollectionList({
    required int sortType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CollectionItem>(
        url: 'bloggerCollection/getBuyCollectionList',
        queryMap: {
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CollectionItem.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///合集详情
  Future<CollectionItem?> bloggerCollectionDetails({
    required int collectionId,
  }) async {
    try {
      final resp = await httpInstance.get<CollectionItem>(
        url: 'bloggerCollection/details',
        queryMap: {
          'collectionId': collectionId,
        },
        complete: CollectionItem.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //  查询频道排行视频(更多)
  Future<List<VideoBaseModel>?> fetchVideosByRanking({
    required int page,
    required int pageSize,
    required int type,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getVideoByRanking',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'type': type,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

//  视频列表-每日推荐

  Future<List<VideoDateGroup>?> dailyRecommendList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/dailyRecommendList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoDateGroup.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
