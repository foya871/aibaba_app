part of 'api.dart';

extension ApiComment on _Api {
  ///获取社区评论列表
  Future<List<CommentDynamicModel>?> fetchCommunityCommentList({
    required int dynamicId,
    required int parentId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommentDynamicModel>(
        url: 'community/dynamic/commentList',
        queryMap: {
          'dynamicId': dynamicId,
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

  ///保存社区评论
  Future<CommentDynamicModel?> saveCommunityComment({
    required CommentSendModel model,
  }) async {
    try {
      final resp = await httpInstance.post<CommentDynamicModel>(
        url: 'community/dynamic/saveComment',
        body: model.toJson(),
        complete: CommentDynamicModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取视频评论列表
  Future<List<CommentModel>?> fetchVideoCommentList(
      {required int videoId, required int page, required int pageSize}) async {
    try {
      final result = await httpInstance.get(
        url: "video/commentList",
        queryMap: {
          "page": page,
          "pageSize": pageSize,
          'videoId': videoId,
        },
        complete: CommentModel.fromJson,
      );
      return result;
    } catch (_) {
      return null;
    }
  }

  ///保存视频评论
  Future<CommentModel?> saveVideoComment2({
    required CommentSendModel model,
  }) async {
    try {
      final resp = await httpInstance.post<CommentModel>(
        url: 'video/saveComment',
        body: model.toJson(),
        complete: CommentModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取小说评论列表
  Future<List<CommentDynamicModel>?> fetchNovelCommentList({
    required int fictionId,
    required int page,
    required int pageSize,
    required int parentId,
  }) async {
    try {
      final resp = await httpInstance.get<CommentDynamicModel>(
        url: 'novel/commentList',
        queryMap: {
          'fictionId': fictionId,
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

  ///保存小说评论
  Future<CommentDynamicModel?> saveNovelComment({
    required CommentSendModel model,
  }) async {
    try {
      final resp = await httpInstance.post<CommentDynamicModel>(
        url: 'fiction/saveComment',
        body: model.toJson(),
        complete: CommentDynamicModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取漫画评论列表
  Future<List<CommentDynamicModel>?> fetchComicCommentList({
    required int dynamicId,
    required int parentId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommentDynamicModel>(
        url: 'comics/comment/commentList',
        queryMap: {
          'comicsId': dynamicId,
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

  ///保存漫画评论
  Future<CommentDynamicModel?> saveCommicComment({
    required CommentSendModel model,
  }) async {
    try {
      final resp = await httpInstance.post<CommentDynamicModel>(
        url: 'comics/comment/saveComment',
        body: model.toJson(),
        complete: CommentDynamicModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取游戏评论列表
  Future<List<CommentDynamicModel>?> fetchGameCommentList({
    required int dynamicId,
    required int parentId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommentDynamicModel>(
        url: 'adultgame/commentList',
        queryMap: {
          'gameId': dynamicId,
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

  ///保存游戏评论
  Future<CommentDynamicModel?> saveGameComment({
    required CommentSendModel model,
  }) async {
    try {
      final resp = await httpInstance.post<CommentDynamicModel>(
        url: 'adultgame/saveComment',
        body: model.toJson(),
        complete: CommentDynamicModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
