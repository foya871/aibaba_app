import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/easy_button.dart';
import '../../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../model/video/cdn_model.dart';
import '../../../../../utils/color.dart';

class ShortSelectLineBottomSheet extends AbstractBottomSheet {
  final List<CdnRsp> lines;
  final CdnRsp? current;
  final ValueCallback<CdnRsp>? onTap;

  ShortSelectLineBottomSheet(
      {required this.lines, required this.current, required this.onTap});
  @override
  Widget build() => _Widget(lines: lines, current: current, onTap: onTap);
}

class _Widget extends StatefulWidget {
  final List<CdnRsp> lines;
  final CdnRsp? current;
  final ValueCallback<CdnRsp>? onTap;
  const _Widget(
      {required this.lines, required this.current, required this.onTap});
  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<_Widget> {
  late CdnRsp? _current;

  @override
  void initState() {
    super.initState();
    _current = widget.current;
  }

  bool _isSelected(CdnRsp cdn) =>
      cdn.id != null &&
      cdn.id!.isNotEmpty &&
      _current != null &&
      cdn.id == _current?.id;

  Widget _buildTitleRow() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          18.horizontalSpace,
          Text(
            '选择线路',
            style: TextStyle(
              fontSize: 17.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          Image.asset(
            AppImagePath.short_close_popup,
            width: 18.w,
            height: 18.w,
          ).onTap(Get.back),
        ],
      );

  Widget _buildOne(CdnRsp cdn, {bool selected = false}) => EasyButton(
        cdn.line ?? '',
        width: 106.w,
        height: 40.w,
        textStyle: TextStyle(
          color: COLOR.primaryText,
          fontSize: 13.w,
          fontWeight: selected ? FontWeight.w500 : null,
        ),
        borderRadius: Styles.borderRadius.all(4.w),
        backgroundColor:
            selected ? COLOR.color_1F7CFF : COLOR.white.withValues(alpha: 0.1),
        onTap: () {
          setState(() {
            _current = cdn;
          });
          if (cdn.id != widget.current?.id) {
            widget.onTap?.call(cdn);
            Get.back();
          }
        },
      );

  Widget _buildLines() => Column(
      spacing: 10.w,
      children: widget.lines
          .slices(3)
          .map(
            (s) => Row(
              spacing: 7.w,
              children: s
                  .map(
                    (e) => _buildOne(
                      e,
                      selected: _isSelected(e),
                    ),
                  )
                  .toList(),
            ),
          )
          .toList());

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          borderRadius: Styles.borderRadius.top(12.w),
          color: COLOR.color_13141F,
        ),
        constraints: BoxConstraints(minHeight: 0.2.sh),
        padding: EdgeInsets.only(top: 16.w, right: 14.w, left: 13.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitleRow(),
            19.verticalSpaceFromWidth,
            _buildLines(),
            SizedBox(height: ScreenUtil().bottomBarHeight + 20.w)
          ],
        ),
      );
}
