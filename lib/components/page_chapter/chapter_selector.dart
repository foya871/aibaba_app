import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:aibaba_app/components/app_bg_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

class ChapterSelector extends StatefulWidget {
  final int chapterCount;
  final Function(int) onChapterSelected;
  final int selectedIndex;

  const ChapterSelector({
    Key? key,
    required this.chapterCount,
    required this.onChapterSelected,
    this.selectedIndex = 0,
  }) : super(key: key);

  @override
  _ChapterSelectorState createState() => _ChapterSelectorState();
}

class _ChapterSelectorState extends State<ChapterSelector> {
  bool isAscending = true;
  int selectedGroupIndex = 0;

  @override
  void initState() {
    super.initState();
    // 根据传入的 selectedIndex 计算并设置选中的分组
    selectedGroupIndex = widget.selectedIndex ~/ 50;
  }

  List<Map<String, dynamic>> get groupedChapters {
    List<Map<String, dynamic>> groups = [];
    for (int i = 0; i < widget.chapterCount; i += 50) {
      int start = i;
      int end = (i + 50) > widget.chapterCount ? widget.chapterCount : i + 50;
      groups.add({
        'title': '${start + 1}-$end',
        'start': start,
        'end': end,
      });
    }
    return isAscending ? groups : groups.reversed.toList();
  }

  int getSelectedGroupIndex(List<Map<String, dynamic>> groups) {
    for (int i = 0; i < groups.length; i++) {
      if (widget.selectedIndex >= groups[i]['start'] &&
          widget.selectedIndex < groups[i]['end']) {
        return i;
      }
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final groups = groupedChapters;
    final selectedGroupIndex = getSelectedGroupIndex(groups);
    final group = groups[selectedGroupIndex];
    final chapters = List.generate(
        group['end'] - group['start'], (index) => group['start'] + index);
    if (!isAscending) {
      chapters.sort((a, b) => b.compareTo(a));
    }

    return Column(
      children: [
        Container(
          height: 26.w,
          child: Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: ListView(
                      padding: EdgeInsets.only(left: 18.w),
                      scrollDirection: Axis.horizontal,
                      children: List.generate(groups.length, (index) {
                        final group = groups[index];
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              this.selectedGroupIndex = index;
                            });
                          },
                          child: AppBgView(
                            height: 30.w,
                            radius: 19.w,
                            margin: EdgeInsets.only(right: 10.w),
                            backgroundColor: selectedGroupIndex == index
                                ? COLOR.themeSelectedColor
                                : COLOR.white.withOpacity(0.1),
                            child: Text(
                              group['title'],
                              style: TextStyle(
                                fontSize: 12.w,
                                color: COLOR.white,
                              ),
                            ).paddingHorizontal(10.w),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isAscending = !isAscending;
                  });
                },
                child: Image.asset(
                  isAscending
                      ? AppImagePath.novel_icon_ascend
                      : AppImagePath.novel_icon_reversed,
                  width: 24.w,
                  height: 24.w,
                  color: COLOR.white,
                ).paddingOnly(right: 25.w), // 添加右侧间距
              ),
            ],
          ),
        ),
        10.verticalSpace,
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 6,
                mainAxisSpacing: 10.w,
                crossAxisSpacing: 10.w,
              ),
              itemCount: chapters.length,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  widget.onChapterSelected(chapters[index]);
                },
                child: Container(
                  width: 45.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    color: chapters[index] == widget.selectedIndex
                        ? COLOR.themeSelectedColor
                        : COLOR.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10.w),
                  ),
                  child: Center(
                    child: TextView(
                      text: "${chapters[index] + 1}",
                      fontSize: 14.w,
                      color: COLOR.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
