import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/keep_alive_wrapper.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/components/no_more/no_more.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/community/archive_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:aibaba_app/views/unbox/unbox_record_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class UnboxHistoryRecordPage extends StatefulWidget {
  const UnboxHistoryRecordPage({super.key});

  @override
  State createState() => _UnboxHistoryRecordPageState();
}

class _UnboxHistoryRecordPageState extends State<UnboxHistoryRecordPage> {
  final _pageSize = 40;
  final PagingController<int, ArchiveModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<ArchiveModel>? result = await Api.getArchiveRecord(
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

  AppBar _buildAppBar() => CommonAppbar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.white),
        backgroundColor: COLOR.transparent,
        title: Text(
          '历史记录',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 18.w,
          ),
        ),
        centerTitle: true,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: KeepAliveWrapper(
        child: RefreshIndicator(
          onRefresh: () => Future.sync(
            () => _pagingController.refresh(),
          ),
          child: PagedListView<int, ArchiveModel>(
            padding: EdgeInsets.only(top: 0.w),
            addAutomaticKeepAlives: true,
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<ArchiveModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return UnboxRecordCell(model: item);
              },
            ),
          ),
        ),
      ),
    );
  }
}
