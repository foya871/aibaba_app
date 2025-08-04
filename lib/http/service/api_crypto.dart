import 'package:get/get.dart';
import 'package:http_service/http_service.dart';

import '../../services/storage_service.dart';

class _ApiCrypto extends IApiCrypto {
  @override
  String get decryptKeySource => Get.find<StorageService>().accessToken ?? '';
  @override
  String get apiEncKey => Get.find<StorageService>().apiEncKey ?? '';
}

// ignore: non_constant_identifier_names
final ApiCrypto = _ApiCrypto();
