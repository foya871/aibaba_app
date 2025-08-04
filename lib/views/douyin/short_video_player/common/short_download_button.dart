import 'package:aibaba_app/components/easy_toast.dart';
import 'package:aibaba_app/model/video/video_detail_model.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/utils/extension.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/diolog/dialog.dart';
import '../../../../generate/app_image_path.dart';

class ShortDownloadButton extends StatelessWidget {
  final VideoDetail detail;
  const ShortDownloadButton(this.detail, {super.key});

  Future<void> _registerDownload(bool redownload) async {
    final ok = await M3u8DownloadManager().registerByDetail(detail);
    if (ok) {
      EasyToast.show('添加成功');
    } else {
      EasyToast.show('添加失败');
    }
  }

  void _toDownloadRecord() => Get.toNamed(Routes.mineDownload);

  Widget _buildIcon() => Image.asset(
        AppImagePath.short_download,
        width: 25.w,
        height: 25.w,
      );

  Widget _buildIdle() => Column(
        spacing: 5.w,
        children: [
          _buildIcon(),
          Text(
            '下载',
            style: TextStyle(fontSize: 12.w),
          )
        ],
      ).onTap(() => _registerDownload(false));

  Widget _buildWaiting() => Column(
        spacing: 5.w,
        children: [
          _buildIcon(),
          Text(
            '等待中',
            style: TextStyle(fontSize: 12.w),
          )
        ],
      ).onTap(_toDownloadRecord);

  Widget _buildDownloading(M3u8DownloadDownloadingEvent event) {
    return Column(
      spacing: 5.w,
      children: [
        _buildIcon(),
        Text(
          event.progressPercentStr ?? '',
          style: TextStyle(fontSize: 12.w),
        )
      ],
    ).onTap(_toDownloadRecord);
  }

  Widget _buildSuccess() => Column(
        spacing: 5.w,
        children: [
          _buildIcon(),
          Text(
            '下载完成',
            style: TextStyle(fontSize: 12.w),
          )
        ],
      ).onTap(_toDownloadRecord);

  Widget _buildError() => Column(
        spacing: 5.w,
        children: [
          _buildIcon(),
          Text(
            '下载',
            style: TextStyle(fontSize: 12.w),
          )
        ],
      ).onTap(() {
        ///下载视频
        if (!Get.find<UserService>().isVIP) {
          showAlertDialog(
            Get.context!,
            title: "温馨提示",
            message: '您当前无下载次数,请前往充值或升级VIP获取下载次数！',
            rightText: "前往",
            messageMaxLines: 2,
            onRightButton: () => Get.toVip(),
          );
          return;
        }
        _registerDownload(true);
      });

  @override
  Widget build(BuildContext context) {
    return VideoDownloadBaseWidget(
      detail.videoId!,
      idleBuilder: (context) => _buildIdle(),
      waitingBuilder: (context) => _buildWaiting(),
      downloadingBuilder: (context, event) => _buildDownloading(event),
      successBuilder: (context) => _buildSuccess(),
      errorBuilder: (context) => _buildError(),
      cancelBuilder: (context) => _buildError(),
    );
  }
}
