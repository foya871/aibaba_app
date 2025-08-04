import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/keep_alive_wrapper.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/portray/portray_cell_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/views/portray/portray_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PortrayMoreListPage extends StatefulWidget {
  const PortrayMoreListPage({
    super.key,
    required this.stationId,
  });

  final int stationId;

  @override
  State createState() => _PortrayMoreListPageState();
}

class _PortrayMoreListPageState extends State<PortrayMoreListPage> {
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
    List<PortrayCellModel>? result = await Api.getPictureListByClass(
      stationId: widget.stationId,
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

  AppBar _buildAppBar() {
    return CommonAppbar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      backgroundColor: COLOR.transparent,
      centerTitle: true,
      title: Text(
        '热门推荐',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 18.w,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: KeepAliveWrapper(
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
      ),
    );
  }
}
