import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/text_view.dart';
import 'package:aibaba_app/model/blogger/collection_model.dart';
import 'package:aibaba_app/routes/routes.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CollectionCell extends StatelessWidget {
  final CollectionModel model;

  const CollectionCell({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ImageView(
          src: model.collectionCoverImg ?? '',
          width: double.infinity,
          height: 200.w,
          borderRadius: BorderRadius.circular(10.w),
        ),
        5.verticalSpace,
        TextView(
          text: model.collectionName ?? "",
          color: COLOR.white,
          fontSize: 13.w,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.start,
        ),
      ],
    ).onOpaqueTap(() {
      Get.toNamed(Routes.collection, arguments: model.collectionId ?? '');
    });
  }
}
