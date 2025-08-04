import 'package:aibaba_app/components/keep_alive_wrapper.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/components/no_more/no_more.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/portray/portray_channel_model.dart';
import 'package:aibaba_app/views/portray/portray_channel_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PortrayRecommendListPage extends StatefulWidget {
  const PortrayRecommendListPage({super.key});

  @override
  State createState() => _PortrayRecommendListPageState();
}

class _PortrayRecommendListPageState extends State<PortrayRecommendListPage> {
  final _pageSize = 100;
  final PagingController<int, PortrayChannelModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<PortrayChannelModel>? result = await Api.getPortrayStations(
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView<int, PortrayChannelModel>(
          padding: EdgeInsets.only(top: 10.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<PortrayChannelModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return PortrayChannelCell(
                model: item,
              );
            },
          ),
        ),
      ),
    );
  }
}
