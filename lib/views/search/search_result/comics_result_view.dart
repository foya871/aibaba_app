import 'package:aibaba_app/views/search/search_result/search_result_comic_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/comics_cell.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';

class ComicsResultView extends StatelessWidget {
  late SearchResultComicController controller;

  ComicsResultView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    controller = Get.put(SearchResultComicController());

    return BaseRefreshSimpleWidget(
      controller,
      child: Container(
        alignment: Alignment.center,
        child: Obx(() {
          return Padding(
            padding: EdgeInsets.all(5.w),
            child: HeightedGridView(
                crossAxisCount: 3,
                noData: controller.dataInited,
                itemCount: controller.data.length,
                rowSepratorBuilder: (ctx, i) => 5.verticalSpace,
                itemBuilder: (context, index) {
                  var model = controller.data[index];
                  return Expanded(
                    child: ComicsCell(
                      comics: model,
                      isPrevent: true,
                      isShowUpdate: true,
                    ),
                  );
                }),
          );
        }),
      ),
    );
  }
}
