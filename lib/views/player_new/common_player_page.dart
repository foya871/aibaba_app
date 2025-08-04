/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 19:08:07
 * @LastEditTime: 2025-07-10 09:17:47
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/player_new/common_player_page.dart
 */
import 'package:aibaba_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

class CommonPlayerPage extends StatefulWidget {
  const CommonPlayerPage({super.key});
  @override
  CommonPlayerPageState createState() => CommonPlayerPageState();
}

class CommonPlayerPageState extends SafeState<CommonPlayerPage> {
  late String playPath;
  final GenericPlayerController _controller = GenericPlayerController();

  @override
  void initState() {
    playPath = Get.arguments;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.scaffoldBg,
      body: GenericPlayer(
        key: ValueKey(playPath),
        GenericPlayerModel(coverImg: '', playUrl: playPath),
        option: GenericPlayerOption(
          controller: _controller,
          isLongVideo: true,
          width: Get.width,
          height: Get.height,
        ),
      ),
    );
  }
}
