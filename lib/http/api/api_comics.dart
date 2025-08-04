part of 'api.dart';

extension ApiCommic on _Api {

  Future<List<ComicCategory>> getComicCategoryByClassMark(int classMark) async {
      try {
        final resp = await httpInstance.get(
          url: 'comics/other/categoryList',
          complete: ComicCategory.fromJson,
          queryMap: {
            'classMark': classMark,
          },
        );
        return resp ?? [];
      } catch (e) {
        return [];
      }
    }

  /// 获取热门漫画
  /// [orderType] 1-最新 2-观看 3-收藏
  Future<List<ComicsBookModel>> getHotComics({
    required int orderType,
    required int page,
    required int categoryId,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'comics/base/findList',
        queryMap: {
          'orderType': orderType,
          'page': page,
          'pageSize': pageSize,
          'categoryId': categoryId,
        },
        complete: ComicsBookModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取热门漫画
  /// [orderType] 1-最新 2-观看 3-收藏
  Future<List<ComicsBookModel>> getHotComicsByCategory({
    required int orderType,
    required int page,
    required int categoryId,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'comics/base/findList',
        queryMap: {
          'orderType': orderType,
          'page': page,
          'pageSize': pageSize,
          'classifyId': categoryId,
        },
        complete: ComicsBookModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<ComicsBookModel>> getHotComicsByStation({
    required int orderType,
    required int page,
    required int categoryId,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'comics/base/findList',
        queryMap: {
          'orderType': orderType,
          'page': page,
          'pageSize': pageSize,
          'categoryId': categoryId,
        },
        complete: ComicsBookModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///漫画 收藏或者取消收藏
  Future<bool> submitLikeOrCancel({
    required int comicsId,
    required bool isCollect,
  }) async {
    try {
      await httpInstance.post(
        url: 'comics/like/submit',
        body: {
          'comicsId': comicsId,
          'isLike': isCollect,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<CommentDynamicModel>?> getComicCommentList({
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

  Future<bool> commicSaveComment({
    required CommentSendModel model,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'comics/comment/saveComment',
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }




}