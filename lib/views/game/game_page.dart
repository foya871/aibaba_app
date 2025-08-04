import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/views/game/game_list_page.dart';
import '../../components/app_bar/common_appbar.dart';
import '../../components/keep_alive_wrapper.dart';
import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../utils/color.dart';
import 'game_controller.dart';

class GamePage extends GetView<GameController> {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _buildAppBar(),
        body: KeepAliveWrapper(
          child: GameListPage(
            index: 0,
            id: controller.stationModel.stationId ?? 0,
          ),
        ));
    /*body: GetBuilder<GameController>(builder: (controller) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (controller.tabController != null) _buildTabBar(),
            if (controller.tabController != null)
              Expanded(
                child: TabBarView(
                  controller: controller.tabController,
                  children: controller.tabs.mapIndexed((index, item) {
                    return KeepAliveWrapper(
                      child: GameListPage(
                        index: index,
                        id: item.gameCollectionId ?? 0,
                      ),
                    );
                  }).toList(),
                ),
              ),
          ],
        );
      }),*/
  }

  AppBar _buildAppBar() {
    return CommonAppbar(
      title: Text(controller.stationModel.stationName),
      titleTextStyle: const TextStyle(
        fontSize: 18,
        color: COLOR.white,
        fontWeight: FontWeight.w500,
      ),
      iconTheme: const IconThemeData(color: COLOR.white),
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      controller: controller.tabController,
      tabs: controller.tabs
          .map((v) => Tab(
                text: v.gameCollectionName,
              ))
          .toList(),
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      // labelPadding: EdgeInsets.zero,
      labelStyle: TextStyle(
          fontSize: 15.w, fontWeight: FontWeight.w600, color: COLOR.white),
      unselectedLabelStyle: TextStyle(
          fontSize: 15.w, fontWeight: FontWeight.w600, color: COLOR.white_60),
      indicator: EasyFixedIndicator(
          color: COLOR.color_1F7CFF, width: 18.w, height: 3.w),
      dividerHeight: 0,
    );
  }
}
