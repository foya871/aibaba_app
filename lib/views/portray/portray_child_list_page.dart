import 'package:aibaba_app/components/keep_alive_wrapper.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/portray/portray_cell_model.dart';
import 'package:aibaba_app/views/portray/portray_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PortrayChildListPage extends StatefulWidget {
  const PortrayChildListPage({
    super.key,
    required this.dataType,
    this.loadType,
    this.classId,
  });

  final int dataType;
  final int? loadType;
  final int? classId;

  @override
  State createState() => _PortrayChildListPageState();
}

class _PortrayChildListPageState extends State<PortrayChildListPage> {
  final _pageSize = 90;
  final PagingController<int, PortrayCellModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<PortrayCellModel>? result;
    if (widget.dataType == 1 ||
        widget.dataType == 2 ||
        widget.dataType == 3 ||
        widget.dataType == 4) {
      result = await Api.fetchPortrayList(
        classId: widget.classId ?? 0,
        orderType: widget.loadType ?? 0,
        page: pageKey,
        pageSize: _pageSize,
      );
    }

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
        child: PagedGridView(
          padding: EdgeInsets.only(left: 10.w, top: 5.w, right: 10.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<PortrayCellModel>(
            itemBuilder: (context, item, index) {
              return PortrayCell(
                portray: item,
              );
            },
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 5.w,
            crossAxisSpacing: 5.w,
            childAspectRatio: 0.62,
          ),
        ),
      ),
    );
  }
}
