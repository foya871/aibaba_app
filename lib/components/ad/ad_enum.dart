///所有项目通用广告枚举
enum AdApiType {
  INVALID(""),
  START("START"), // 启动页 100  ("750*1624 / 750*806 / 750*533")
  START_POP_UP("START_POP_UP"), // 启动弹框 200 ("660*300")
  PLAY_PAGE_THUMBNAIL("PLAY_PAGE_THUMBNAIL"), // 播放页小图 400 ("300*60")
  INSERT_IMAGE("INSERT_IMAGE"), // 插入广告 500 ("710*200")
  TEXT("TEXT"), // 文字广告 600 ("配置最多4个字")
  NAV_ICON("NAV_ICON"), // 福利图标广告 700 ("150*150")
  INSERT_ICON("INSERT_ICON"), // 插入图标广告 800 ("150*150")
  LONG_VIDEO_PLAY_START("LONG_VIDEO_PLAY_START"), // 播放页开头广告 900 ("750*460")
  THREE_COLUMN_WATERFALL_VERTICAL(
      "THREE_COLUMN_WATERFALL_VERTICAL"), // 三列瀑布流竖版广告 1000 ("230*320")
  INDEX_POP_ICON("INDEX_POP_ICON"), // 弹窗九宫格图标 1100 ("150*150")
  TOP_VERTICAL_BANNER("TOP_VERTICAL_BANNER"), // 顶部竖版banner 1200 ("230*320")
  ONE_COLUMN_WATERFALL_VERTICAL(
      "ONE_COLUMN_WATERFALL_VERTICAL"), // 单列瀑布流横版广告 1300 ("710*400")
  FLOATING_ICON_BOTTOM_RIGHT(
      "FLOATING_ICON_BOTTOM_RIGHT"), // 悬浮图标文字广告 1400 ("150*150")
  COMMENT_TEXT("COMMENT_TEXT"), // 评论区文字广告2000
  ;

  final String name;

  const AdApiType(this.name);
}

///广告展示类型
enum AdShowType {
  single("single"), // 单个广告
  multiple("multiple"), // 多个广告
  insert("insert"), // 插入广告
  ;

  final String type;

  const AdShowType(this.type);
}
