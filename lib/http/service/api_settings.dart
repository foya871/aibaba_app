import 'package:get/get.dart';
import 'package:http_service/http_service.dart';

import '../../components/diolog/dialog.dart';
import '../../env/environment_service.dart';
import '../../generate/app_build_config.dart';
import '../../services/storage_service.dart';
import '../api/login.dart';
import 'api_crypto.dart';
import 'api_white_list.dart';
import 'restart_app_dialog.dart';

class ApiSettings extends IApiSettings {
  ApiSettings()
      : super(
          crypto: ApiCrypto,
          appName: AppBuildConfig.appName,
          appVersion: AppBuildConfig.appVersion,
        );

  final _storage = Get.find<StorageService>();

  @override
  String get baseUrl => Environment.kbaseAPI;

  @override
  String get deviceId => _storage.deviceId ?? '';

  @override
  String get deviceInfo => _storage.deviceInfo ?? '';

  @override
  ApiSpCodeHandler get spCodeHandler => ApiSpCodeHandlers.makeDefault(
        handleTokenError: (_) => loginAPi(deviceId),
        handleRefreshAuthorization:
            ApiSpCodeHandlers.makeRefreshAuthorizationHandler(
                _storage.updateAccessToken),
        handleDefault: (code, resp) => RestartAppDialog.show(
          url: resp.realUri.path,
          code: code,
        ),
        handleApiAuth: (_) => fetchRefreshToken(),
      );

  @override
  void toast(String msg) => showToast(msg);

  @override
  List<ApiRequestHeadersBuilder> get requestHeadersBuilders => [
        ApiRequestInterceptor.makeBaseHeadersBuilder(),
        ApiRequestInterceptor.makeAccessTokenHeadersBuilder(
          accessTokenGetter: () => _storage.accessToken ?? '',
          test: (options) => !ApiWhiteList.whiteList.contains(options.uri.path),
        )
      ];
}
