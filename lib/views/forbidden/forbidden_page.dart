/*
 * @Author: wangdazhuang
 * @Date: 2025-02-22 13:58:01
 * @LastEditTime: 2025-02-26 20:05:04
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/forbidden/forbidden_page.dart
 */
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/views/home/home_page.dart';

import '../../services/user_service.dart';

class ForbiddenPage extends StatelessWidget {
  const ForbiddenPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(child: Text('forbidden')),
      );
}
