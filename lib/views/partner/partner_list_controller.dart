import 'package:aibaba_app/components/ad/ad_enum.dart';
import 'package:aibaba_app/components/ad/ad_info_model.dart';
import 'package:aibaba_app/services/storage_service.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PartnerListController extends GetxController with StateMixin {
  final AdStations classifyName;
  PartnerListController({required this.classifyName});

  final pageController = PagingController<int, AdInfoModel>(firstPageKey: 1);
  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    change(null, status: RxStatus.loading());
    pageController.addPageRequestListener((pageKey) {
      _loadData(pageKey);
    });
    change(null, status: RxStatus.success());
    super.onInit();
  }

  Future<List<AdInfoModel>> _fetchAdList() async {
    final stationId = classifyName.stationId;
    final ads = Get.find<StorageService>().ads ?? [];
    if (ads.isEmpty) return [];
    final arr = ads
        .where((e) =>
            e.adPlace == AdApiType.NAV_ICON.name &&
            (e.stations != null &&
                e.stations!.any((station) => station.stationId == stationId)))
        .toList();
    return arr;
  }

  void _loadData(int pageKey) async {
    final result = await _fetchAdList();
    pageController.appendLastPage(result);
    // if (result.isNotEmpty) {
    //   if (result.length < 30) {
    //     pageController.appendLastPage(result);
    //   } else {
    //     pageController.appendPage(result, pageKey + 1);
    //   }
    // } else {
    //   pageController.appendLastPage(result);
    // }
  }
}
