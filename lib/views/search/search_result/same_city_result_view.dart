import 'package:aibaba_app/views/search/search_result/search_result_city_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../community/same_city/same_city_cell.dart';

class SameCityResultView extends StatelessWidget {
  late SearchResultCityController controller;

  SameCityResultView({super.key});

  @override
  Widget build(BuildContext context) {
    controller = Get.put(SearchResultCityController());
    return BaseRefreshSimpleWidget(
      controller,
      child: Obx(() {
        return Padding(
          padding: EdgeInsets.all(12.w),
          child: HeightedGridView(
            noData: controller.dataInited,
            itemCount: controller.data.length,
            itemBuilder: (context, index) {
              var model = controller.data[index];
              return SameCityCell(model: model);
            },
            crossAxisCount: 2,
          ),
        );
      }),
    );
  }
}
