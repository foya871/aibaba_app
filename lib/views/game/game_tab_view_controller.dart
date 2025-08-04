

import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/classify/classify_models.dart';
import 'package:aibaba_app/model/comics/comic_catagory.dart';
import 'package:aibaba_app/model/comics/comics_classify.dart';
import 'package:aibaba_app/model/comics/novel_category.dart';
import 'package:aibaba_app/model/game/game_type_model.dart';
import 'package:aibaba_app/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class GameHomePageController extends GetxController
    with GetSingleTickerProviderStateMixin {

  var stations = RxList<ClassifyModel>.empty(growable: true).obs;

  late var tabController;

  RxList<GameTypeModel> categories = <GameTypeModel>[].obs;



  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
    getClassData(tabIndex: 0);
  }

  /**
   *
   * /api/comics/other/classList
   *
   * 推荐页：
      1.调用 /api/comics/other/categoryList 获取频道类别列表
      参数传1：
      @ApiModelProperty("类别标记：1-频道 2-普通")
      private Integer classMark;

      2.根据返回的频道类别列表调用
      /api/comics/base/findList
      传以下参数
      @ApiModelProperty(value = "频道类别id")
      private Long categoryId;
      @ApiModelProperty("排序方式：1-热门 2-最新 3-点赞 4-随机")
      private Integer orderType = 1;
      以及分页参数 热门推荐仅需查询9条记录 点击更多更新分页参数即可
   */

  /// 1、获取指定 tab 页数据
  void getClassData({required int tabIndex, bool isRefresh = false}) async {
    Api.getGameClassList().then((response){
      logger.i("$response");
      List<GameTypeModel> tempCategories = [ new GameTypeModel(gameCollectionName: "热门推荐")];
      tempCategories.addAll(response);
      tabController = TabController(length: tempCategories.length, vsync: this);
      // 根据 categories 的长度重新设置 tabController 的长度
      // 为每个 category 创建对应的 ComicsTabPageController
      categories.value = tempCategories;
    });
  }

}