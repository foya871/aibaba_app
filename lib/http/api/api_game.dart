part of 'api.dart';

extension ApiGame on _Api {
  ///获取游戏图片列表
  ///GameRuleType 筛选
  ///gameCollectionId 分类获取到的
  Future<List<GameCellModel>> fetchGameList({
    GameRuleType? type,
    int? stationId,
    int? page,
    int? pageSize,
  }) async {
    try {
      List<GameCellModel> result = await httpInstance.get(
          url: 'adultgame/getGameList',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
            'stationId': stationId,
            'type': type?.type,
          },
          complete: GameCellModel.fromJson);
      return result;
    } catch (e) {
      return [];
    }
  }

  ///获取游戏分类列表
  Future<List<GameTypeModel>> fetchGameTypeList() async {
    try {
      List<GameTypeModel> result = await httpInstance.get(
          url: 'adultgame/getGameCollections',
          complete: GameTypeModel.fromJson);
      return result;
    } catch (e) {
      return [];
    }
  }

  ///获取游戏详情
  ///gameId 由 列表里面获取到的
  Future<GameDetailModel?> fetchGameDetailById(int gameId) async {
    try {
      GameDetailModel result = await httpInstance.get(
          url: 'adultgame/gameDetail',
          queryMap: {
            'id': gameId,
          },
          complete: GameDetailModel.fromJson);

      return result;
    } catch (e) {
      return null;
    }
  }

  ///购买游戏
  ///gameId 详情里面的ID
  Future<bool> toBuyGame(int gameId) async {
    dynamic result;
    try {
      result = await httpInstance.post(url: 'adultgame/buyGame', body: {
        'gameId': gameId,
      });
    } catch (e) {}

    return result != null;
  }

  Future<List<GameTypeModel>> getGameClassList() async {
    try {
      final resp = await httpInstance.get(
        url: 'adultgame/getGameCollection',
        complete: GameTypeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<StationModel>> getGameCategoryByClassMark() async {
    try {
      final resp = await httpInstance.get(
        url: 'adultgame/getGameStations',
        complete: StationModel.fromJson,
        queryMap: {},
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

// /// 获取热门漫画
// /// [orderType] 1-最新 2-观看 3-收藏
  Future<List<GameCellModel>> getHotGameStation({
    required int orderType,
    required int page,
    required int stationId,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'adultgame/getGameList',
        queryMap: {
          'orderType': orderType,
          'page': page,
          'pageSize': pageSize,
          'stationId': stationId,
        },
        complete: GameCellModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<GameCellModel>> getHotGameByCategory({
    required int orderType,
    required int page,
    required int gameCollectionId,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'adultgame/getGameList',
        queryMap: {
          'orderType': orderType,
          'page': page,
          'pageSize': pageSize,
          'gameCollectionId': gameCollectionId,
        },
        complete: GameCellModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<bool> gameLike({
    required int gameId,
    required bool isLike,
  }) async {
    try {
      String apiUrl = 'adultgame/like/submit';
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'gameId': gameId,
          'isLike': isLike,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<CommentDynamicModel>?> getGameCommentList({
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

  Future<bool> gameSaveComment({
    required CommentSendModel model,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'adultgame/saveComment',
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

//
// /// 获取热门漫画
// /// [orderType] 1-最新 2-观看 3-收藏
// Future<List<ComicsBookModel>> getHotComicsByCategory({
//   required int orderType,
//   required int page,
//   required int categoryId,
//   int pageSize = 20,
// }) async {
//   try {
//     final resp = await httpInstance.get(
//       url: 'comics/base/findList',
//       queryMap: {
//         'orderType': orderType,
//         'page': page,
//         'pageSize': pageSize,
//         'categoryId': categoryId,
//       },
//       complete: ComicsBookModel.fromJson,
//     );
//     return resp ?? [];
//   } catch (e) {
//     return [];
//   }
// }
}
