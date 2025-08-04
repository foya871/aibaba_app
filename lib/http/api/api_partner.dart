/*
 * @Author: momomo1123
 * @Date: 2025-04-17 15:09:31
 * @Description: 
 * @FilePath: /aibaba_app/lib/http/api/api_activity.dart
 */
part of 'api.dart';

extension ApiApplication on _Api {
  ///合作伙伴分类
  Future<List<AdStations>> fetchPartnerClassifyList() async {
    try {
      final resp = await httpInstance.get(
        url: 'all/ad/station/list',
        complete: AdStations.fromJson,
      );
      return resp;
    } catch (e) {
      return [];
    }
  }

  /// 获取合作伙伴列表
  // Future<List<PartnerAppModel>> fetchPartnerByClassify({
  //   required String classifyId,
  //   required int page,
  //   required int pageSize,
  // }) async {
  //   try {
  //     final resp = await httpInstance.get<PartnerAppModel>(
  //       url: 'sys/partner/list',
  //       queryMap: {
  //         'nameClass': classifyId,
  //         'page': page,
  //         'pageSize': pageSize,
  //       },
  //       complete: PartnerAppModel.fromJson,
  //     );
  //     return resp ?? [];
  //   } catch (e) {
  //     return [];
  //   }
  // }

  ///合作伙伴上报
  Future<void> reportPartnerTap({required String id}) async {
    httpInstance.post(
      url: "sys/partner/click/report",
      body: {"id": id},
    );
  }

  /// 获取商务合作
  Future<String> getContact() async {
    try {
      final resp = await httpInstance.get<OfficialCommunityModel>(
          url: 'sys/group/list', complete: OfficialCommunityModel.fromJson);
      final match = (resp as List)
          .whereType<OfficialCommunityModel?>()
          .firstWhere((item) => item?.type == 2, orElse: () => null);
      return match?.link ?? "";
    } catch (e) {
      return "";
    }
  }
}
