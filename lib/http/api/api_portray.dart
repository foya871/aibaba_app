part of 'api.dart';

extension ApiPortray on _Api {
  /// 获取写真图片列表
  /// classId 分类列表返回的 id
  /// PortrayRuleType 筛选分类
  Future<List<PortrayCellModel>> fetchPortrayList({
    required int classId,
    required int orderType,
    required int page,
    required int pageSize,
  }) async {
    try {
      List<PortrayCellModel> result = await httpInstance.get(
          url: 'portray/getPictureListByClass',
          queryMap: {
            'page': page,
            'orderType': orderType,
            'pageSize': pageSize,
            'classId': classId,
          },
          complete: PortrayCellModel.fromJson);

      return result;
    } catch (e) {
      return [];
    }
  }

  /// 获取写真分类列表
  Future<List<PortrayTypeModel>> fetchPortrayTypeList() async {
    try {
      List<PortrayTypeModel> result = await httpInstance.get(
          url: 'portray/getClass', complete: PortrayTypeModel.fromJson);

      return result;
    } catch (e) {
      return [];
    }
  }

  /// 获取写真详情
  /// portrayPicId 列表接口里面获取的ID
  Future<PortrayDetailModel?> fetchPortrayDetailById(
    int portrayPicId,
  ) async {
    try {
      PortrayDetailModel result = await httpInstance.get(
          url: 'portray/getPictureDetailById',
          queryMap: {
            'portrayPicId': portrayPicId,
          },
          complete: PortrayDetailModel.fromJson);

      return result;
    } catch (e) {
      return null;
    }
  }

  /// 收藏
  /// isFavorite 是目标状态，isFavorite true表示收藏，false表示取消收藏
  Future<bool> favoritePortray(int portrayPicId, bool isFavorite) async {
    dynamic result;
    try {
      result = await httpInstance.post(url: 'portray/favoritePicture', body: {
        'isLike': isFavorite,
        'portrayPicId': portrayPicId,
      });
    } catch (e) {}

    return result != null;
  }

  /// 喜欢
  /// isLike 是目标状态，isLike true表示收藏，false表示取消收藏
  Future<bool> likePortray(int portrayPicId, bool isLike) async {
    dynamic result;
    try {
      result = await httpInstance.post(url: 'portray/likePicture', body: {
        'isLike': isLike,
        'portrayPicId': portrayPicId,
      });
    } catch (e) {}
    return result != null;
  }

  Future<List<PortrayChannelModel>?> getPortrayStations({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<PortrayChannelModel>(
        url: 'portray/getPortrayStationsData',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: PortrayChannelModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<PortrayCellModel>?> getPictureListByClass({
    required int stationId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<PortrayCellModel>(
        url: 'portray/getPictureListByClass',
        queryMap: {
          'stationId': stationId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: PortrayCellModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
