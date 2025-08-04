/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2025-07-15 09:56:28
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/http/api/api_sys.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiSys on _Api {
  /// 系统消息
  Future<List<SystemNoticeModel>?> fetchSystemNotice(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get<SystemNoticeModel>(
        url: 'information/sys/notice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SystemNoticeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<String> getNewCustomerService(String domain, String deviceId) async {
    try {
      final response = await httpInstance.get(
        url: '${domain}news/customer/sign/tourists',
        queryMap: {
          'deviceId': deviceId,
        },
        complete: ServiceModel.fromJson,
      );
      if (response != null) {
        ServiceModel serviceModel = response;
        return serviceModel.signUrl ?? "";
      }
      return "";
    } catch (e) {
      return "";
    }
  }

  ///系统公共(需要获取里面的精品应用--appCenterUrl)
  Future<String> getRecommendH5Url() async {
    try {
      final response = await httpInstance.get(
        url: 'url/recommend/getH5Url',
      );
      String url = response['url'];
      return url;
    } catch (e) {
      return "";
    }
  }

  ///永久网址
  Future<List<PermanentAddressModel>> getPermanentAddress() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/getPermanentAddress',
        complete: PermanentAddressModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  Future<ProvincesCityModel?> getProvincesCityData() async {
    try {
      final response = await httpInstance.get(
        url: 'region/regionList',
        complete: ProvincesCityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///检查版本更新
  Future<AppUpdateModel?> checkVersion() async {
    try {
      final updates = await httpInstance.get<AppUpdateModel>(
          url: 'sys/version/update', complete: AppUpdateModel.fromJson);
      if (updates is AppUpdateModel && updates.hasNewVersion == true) {
        return updates;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  ///获取福袋
  Future<List<LuckBagModel>?> getLuckBag() async {
    try {
      final resp = await httpInstance.get<LuckBagModel>(
        url: "sys/getLuckyBagPrize",
        complete: LuckBagModel.fromJson,
      );
      return resp ?? [];
    } catch (_) {
      return [];
    }
  }

  ///获取AI链接
  Future<String?> fetchAILink({CancelToken? cancelToken}) async {
    try {
      final resp = await httpInstance.get(
        url: "aiboxNew/getJumpLink",
        token: cancelToken,
      );
      if (resp case {'data': String url}) {
        await localStore.updateAiLink(url);
        return url;
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}
