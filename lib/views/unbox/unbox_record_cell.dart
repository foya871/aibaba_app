import 'package:aibaba_app/components/easy_toast.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/model/community/archive_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class UnboxRecordCell extends StatelessWidget {
  const UnboxRecordCell({
    super.key,
    required this.model,
  });

  final ArchiveModel model;

  @override
  Widget build(BuildContext context) {
    var typeTxt = '';
    if (model.type != null) {
      if (model.type == 'phone') {
        typeTxt = '手机号';
      } else if (model.type == 'qq') {
        typeTxt = 'QQ号';
      } else if (model.type == 'weibo') {
        typeTxt = '微博账号';
      } else if (model.type == 'identity') {
        typeTxt = '身份证号';
      }
    }
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.color_2D2D2D,
        borderRadius: BorderRadius.circular(5.w),
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '$typeTxt：${model.accountNo ?? ''}',
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 14.w,
                      ),
                    ),
                    Text(
                      Utils.dateFmt(model.createdAt ?? '',
                          ['yyyy', '.', 'mm', '.', 'dd']),
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 14.w,
                      ),
                    ).marginOnly(top: 5.w),
                  ],
                ),
              ),
              Image.asset(
                AppImagePath.unbox_record_copy,
                width: 57.w,
                height: 23.w,
              ).onOpaqueTap(() async {
                await Clipboard.setData(ClipboardData(text: model.info ?? ''));
                EasyToast.show('复制成功');
              }),
            ],
          ),
          Text(
            model.info ?? '',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 14.w,
            ),
          ).marginOnly(top: 5.w),
        ],
      ).marginAll(10.w),
    ).marginOnly(left: 10.w, right: 10.w, bottom: 10.w);
  }
}
