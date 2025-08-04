import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/model/game/game_cell_model.dart';

import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/services/user_service.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/utils/enum.dart';
import 'package:aibaba_app/utils/logger.dart';

import '../../model/portray/portray_cell_model.dart';
import '../../components/diolog/dialog.dart';

class GameCell extends StatelessWidget {
  const GameCell({super.key, required this.game});

  final GameCellModel game;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 174.w,
      height: 144.w,
      child: GestureDetector(
        onTap: () {
          Get.toGameDetail(gameId: game.gameId ?? 0);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 174 / 98,
              child: ImageView(
                src: game.coverPicture ?? '',
                borderRadius: BorderRadius.circular(8.w),
              ),
            ),
            5.verticalSpace,
            TextView(
              text: game.gameName ?? '',
              fontSize: 13.w,
              color: COLOR.white,
              fontWeight: FontWeight.w500,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
