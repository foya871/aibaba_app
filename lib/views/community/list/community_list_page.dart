import 'package:aibaba_app/components/keep_alive_wrapper.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/components/no_more/no_more.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/community/community_model.dart';
import 'package:aibaba_app/utils/enum.dart';

import 'package:aibaba_app/views/community/list/community_cell.dart';
import 'package:aibaba_app/views/community/widget/community_ad.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_info_model.dart';
import '../../../components/ad/ad_utils.dart';

class CommunityListPage extends StatefulWidget {
  const CommunityListPage({
    super.key,
    required this.dataType,
    this.loadType,
    this.topic,
    this.userId,
    this.isUser,
  });

  final int dataType;
  final int? loadType;
  final String? topic;
  final int? userId;
  final bool? isUser;

  @override
  State createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<CommunityListPage> {
  final _pageSize = 40;
  final PagingController<int, CommunityModel> _pagingController =
      PagingController(firstPageKey: 1);

  final intervalNum = adHelper.getInsertIntervalWeight(AdApiType.INSERT_ICON);
  List<AdInfoModel> ads = adHelper.getAdLoadInOrder(AdApiType.INSERT_ICON);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<CommunityModel>? result;
    if (widget.dataType == 1 ||
        widget.dataType == 2 ||
        widget.dataType == 3 ||
        widget.dataType == 4 ||
        widget.dataType == 5) {
      result = await Api.getDynamicList(
        loadType: widget.loadType ?? 0,
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 6 ||
        widget.dataType == 7 ||
        widget.dataType == 8 ||
        widget.dataType == 9 ||
        widget.dataType == 10) {
      result = await Api.getTopicDynamicList(
        topic: widget.topic ?? '',
        loadType: widget.loadType ?? 0,
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 11) {
      result = await Api.getUserDynamicList(
        userId: widget.userId ?? 0,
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
        child: PagedListView<int, CommunityModel>(
          padding: EdgeInsets.only(top: 0.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              if ((widget.dataType == 1 ||
                      widget.dataType == 2 ||
                      widget.dataType == 3 ||
                      widget.dataType == 4 ||
                      widget.dataType == 5) &&
                  index > 0 &&
                  intervalNum > 0 &&
                  (index + 1) % intervalNum == 0 &&
                  ads.isNotEmpty) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommunityCell(model: item),
                    CommunityAd(address: AdApiType.INSERT_ICON)
                        .marginOnly(left: 10.w, bottom: 10.w),
                  ],
                );
              }
              return CommunityCell(
                model: item,
                isUser: widget.isUser,
              );
            },
          ),
        ),
      ),
    );
  }
}
