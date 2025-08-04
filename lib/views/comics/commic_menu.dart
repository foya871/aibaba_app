import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:aibaba_app/model/comics/comics_book.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../components/text_view.dart';

class ComicMenuPage extends StatefulWidget {
  final ComicsBookModel comicsBook;
  final Function(int, ChapterList)? onChapterSelected;
  final Function(int, ChapterList)? onLikeTapped; // 新增点赞回调接口

  ComicMenuPage({
    required this.comicsBook,
    this.onChapterSelected,
    this.onLikeTapped, // 新增点赞回调参数
  });

  @override
  _ComicMenuPageState createState() => _ComicMenuPageState();
}

class _ComicMenuPageState extends State<ComicMenuPage>
    with TickerProviderStateMixin {
  bool _isAscending = true;

  // 将章节列表按季分组
  List<List<ChapterList>> _groupChaptersBySeason(List<ChapterList> chapters) {
    List<List<ChapterList>> groupedChapters = [];
    List<ChapterList> currentSeason = [];

    for (int i = 0; i < chapters.length; i++) {
      currentSeason.add(chapters[i]);
      if ((i + 1) % 50 == 0 || i == chapters.length - 1) {
        groupedChapters.add(currentSeason);
        currentSeason = [];
      }
    }

    return groupedChapters;
  }

  @override
  Widget build(BuildContext context) {
    List<List<ChapterList>> _chapters = [];
    _chapters.add(widget.comicsBook.chapterList ?? []);
    var tabController = TabController(length: _chapters.length, vsync: this);
    return Scaffold(
      appBar: CommonAppbar(
        title: Text('漫画菜单'),
        leadingWidth: 44.w,
        actions: [
        ],
      ),
      body: Column(
        children: [
          /*TabBar(
            controller: tabController,
            tabs: List.generate(1, (index) => Tab(text: '目录')),
          ),*/
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: _chapters.map((seasonChapters) {
                return Column(children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 11.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                            child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            TextView(
                              text: widget.comicsBook.isEnd == true
                                  ? "完结"
                                  : "连载中",
                              fontSize: 12.w,
                              color: COLOR.color_999999,
                            ),
                            // 添加竖线分隔符
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 10.w),
                              width: 1.w,
                              height: 12.w,
                              color: COLOR.color_999999,
                            ),
                            TextView(
                              text: "本季共${widget.comicsBook.chapterNewNum}个内容",
                              fontSize: 12.w,
                              color: COLOR.color_999999,
                            ),
                            // 添加竖线分隔符
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 10.w),
                              width: 1.w,
                              height: 12.w,
                              color: COLOR.color_999999,
                            ),
                            TextView(
                                text: "${widget.comicsBook.chapterNewNum}篇正文",
                                fontSize: 12.w,
                                color: COLOR.color_999999),
                            const Spacer(),
                          ],
                        )),
                        Text(_isAscending ? '正序' : '逆序'),
                        IconButton(
                          icon: Icon(Icons.swap_vert),
                          onPressed: () {
                            setState(() {
                              _isAscending = !_isAscending;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                      child: ListView.builder(
                          itemCount: seasonChapters.length,
                          padding: EdgeInsets.symmetric(
                              horizontal: 11.w),
                          itemBuilder: (context, index) {
                            var itemIndex = index;
                            if (!_isAscending) {
                              itemIndex = seasonChapters.length - index - 1;
                            }
                            final chapter = seasonChapters[itemIndex];
                            return GestureDetector(
                              onTap: () {
                                if (widget.onChapterSelected != null) {
                                  widget.onChapterSelected!(itemIndex, chapter);
                                }
                              },
                              child: Container(
                                margin: EdgeInsets.only(bottom: 10.w), // 控制上下间距
                                child: Row(
                                  children: [
                                    // 头像部分
                                    ImageView(
                                      src: chapter.coverImg ??
                                          "",
                                      width: 136.w,
                                      height: 76.w,
                                      borderRadius: BorderRadius.circular(8.w),
                                    ),
                                    SizedBox(width: 15.w), // 间距
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // 标题部分
                                          TextView(
                                            text: chapter.chapterTitle ?? "",
                                            fontSize: 15.w,
                                            color: COLOR.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          20.verticalSpaceFromWidth, // 间距
                                          // 点赞数部分
                                          Row(
                                            children: [
                                              // 日期部分
                                              TextView(
                                                text: formatDate(
                                                    DateTime.parse(
                                                        chapter.createdAt ??
                                                            ""),
                                                    [yyyy, '-', mm, '-', dd]),
                                                fontSize: 13.w,
                                                color: COLOR.color_8e8e93,
                                              ),

                                              Expanded(child: Container()),

                                              GestureDetector(
                                                onTap: () {
                                                  if (widget.onLikeTapped !=
                                                      null) {
                                                    widget.onLikeTapped!(
                                                        itemIndex, chapter);
                                                  }
                                                },
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                        chapter.isLike == false
                                                            ? AppImagePath
                                                                .short_like
                                                            : AppImagePath
                                                                .short_like_y, width: 13.w,),
                                                    SizedBox(width: 5.w), // 间距
                                                    TextView(
                                                      text:
                                                          "${chapter.fakeLikes ?? 0}",
                                                      fontSize: 13.w,
                                                      color: COLOR.color_8e8e93,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }))
                ]);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
