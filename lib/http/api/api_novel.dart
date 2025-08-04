part of 'api.dart';

extension ApiNovel on _Api {

  Future<List<NovelStation>> getNovelCategoryByClassMark() async {
      try {
        final resp = await httpInstance.get(
          url: 'fiction/station/getFictionStation',
          complete: NovelStation.fromJson,
        );
        return resp ?? [];
      } catch (e) {
        return [];
      }
    }

  /// 获取热门漫画
  /// [orderType] 1-最新 2-观看 3-收藏
  Future<List<NovelList>> getHotNovelByCategory({
    required int orderType,
    required int page,
    int stationId = -1,
    int classId = -1,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'fiction/base/findList',
        queryMap: {
          'orderType': orderType,
          'page': page,
          'pageSize': pageSize,
          'stationId': stationId,
          'fictionType': 1,
          // 'recommend':true,
        },
        complete: NovelList.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<NovelList>> getHotNovelByClassId({
    required int orderType,
    required int page,
    required int classId,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'fiction/base/findList',
        queryMap: {
          'orderType': orderType,
          'page': page,
          'pageSize': pageSize,
          // 'recommend':true,
          'classId': classId,
          "fictionType": 1,
        },
        complete: NovelList.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<bool> novelSubmitLikeOrCancelSubmit({
    required int fictionId,
    required bool isLike,
  }) async {
    try {
      await httpInstance.post(
        url: 'fiction/like/submit',
        body: {
          'fictionId': fictionId,
          'isLike': isLike,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> novelSaveComment({
    required CommentSendModel model,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'fiction/saveComment',
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<CommentDynamicModel>?> getNovelCommentList({
    required int dynamicId,
    required int parentId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommentDynamicModel>(
        url: 'fiction/commentList',
        queryMap: {
          'fictionId': dynamicId,
          'parentId': parentId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommentDynamicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }


}