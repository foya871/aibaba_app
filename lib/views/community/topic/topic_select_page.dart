import 'package:aibaba_app/components/app_bar/common_appbar.dart';
import 'package:aibaba_app/components/easy_toast.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/components/keep_alive_wrapper.dart';
import 'package:aibaba_app/components/no_more/no_data.dart';
import 'package:aibaba_app/components/no_more/no_more.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/http/api/api.dart';
import 'package:aibaba_app/model/community/community_topic_model.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class TopicSelectPage extends StatefulWidget {
  const TopicSelectPage({
    super.key,
    required this.success,
  });

  final Function success;

  @override
  State createState() => TopicSelectPageState();
}

class TopicSelectPageState extends State<TopicSelectPage> {
  final _pageSize = 100;
  final PagingController<int, CommunityTopicModel> _pagingController =
      PagingController(firstPageKey: 1);
  var topics = <CommunityTopicModel>[];
  var createTopics = <CommunityTopicModel>[];
  var topicTxt = '';
  var topicNum = 0;
  FocusNode topicFocusNode = FocusNode();
  TextEditingController topicEditingController = TextEditingController();
  ValueNotifier<String> defaultText = ValueNotifier('自定义标签，最多 5 个字');

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  void dispose() {
    topicFocusNode.dispose();
    topicEditingController.dispose();
    super.dispose();
  }

  Future _initListData(int pageKey) async {
    var result = await Api.getCommunityTopic(
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
      setState(() {
        topics.clear();
        var list = <CommunityTopicModel>[];
        for (int i = 0; i < createTopics.length; i++) {
          if (createTopics[i].selected == true) {
            list.add(createTopics[i]);
          }
        }

        topicNum = topics.length + list.length;
      });
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  _notifyItemChanged(int position) {
    setState(() {
      bool selected = _pagingController.itemList?[position].selected ?? false;
      CommunityTopicModel? topic = _pagingController.itemList?[position];
      if (selected) {
        topics.remove(topic);
      } else {
        if (topicNum >= 3) {
          EasyToast.show('最多选择3个话题');
          return;
        }
      }
      _pagingController.itemList?[position].selected = !selected;
      if (_pagingController.itemList?[position].selected == true) {
        topics.add(topic!);
      }

      var list = <CommunityTopicModel>[];
      for (int i = 0; i < createTopics.length; i++) {
        if (createTopics[i].selected == true) {
          list.add(createTopics[i]);
        }
      }

      topicNum = topics.length + list.length;
    });
  }

  _notifyChanged(String text) {
    setState(() {
      bool selected = false;
      for (int i = 0; i < createTopics.length; i++) {
        if (createTopics[i].name == text) {
          selected = createTopics[i].selected!;
        }
      }

      if (!selected) {
        if (topicNum >= 3) {
          EasyToast.show('最多选择3个话题');
          return;
        }
      }

      for (int i = 0; i < createTopics.length; i++) {
        if (createTopics[i].name == text) {
          createTopics[i].selected = !createTopics[i].selected!;
        }
      }

      var list = <CommunityTopicModel>[];
      for (int i = 0; i < createTopics.length; i++) {
        if (createTopics[i].selected == true) {
          list.add(createTopics[i]);
        }
      }
      topicNum = topics.length + list.length;
    });
  }

  _addTopic(String text) {
    setState(() {
      if (topicNum >= 3) {
        EasyToast.show('最多输入3个话题');
        return;
      }

      createTopics.add(CommunityTopicModel.add(text, true));

      var list = <CommunityTopicModel>[];
      for (int i = 0; i < createTopics.length; i++) {
        if (createTopics[i].selected == true) {
          list.add(createTopics[i]);
        }
      }
      topicNum = topics.length + list.length;
    });
  }

  Future createTopicDialog() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset(
                AppImagePath.community_dialog_close,
                width: 30.w,
                height: 30.w,
              ).onOpaqueTap(() {
                Navigator.pop(context);
              }),
              Container(
                width: 265.w,
                height: 165.w,
                decoration: BoxDecoration(
                  color: COLOR.color_2D2D2D,
                  borderRadius: BorderRadius.circular(10.w),
                ),
                child: Column(
                  children: <Widget>[
                    Text(
                      '创建话题',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 18.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).marginOnly(top: 10.w),
                    Divider(
                      color: COLOR.color_1F1F1F,
                      thickness: 1.w,
                      height: 0.w,
                    ),
                    Container(
                      width: 235.w,
                      height: 40.w,
                      decoration: BoxDecoration(
                        color: COLOR.color_444444,
                        borderRadius: BorderRadius.circular(10.w),
                      ),
                      child: Center(
                        child: TextField(
                          focusNode: topicFocusNode,
                          controller: topicEditingController,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          maxLength: 5,
                          keyboardType: TextInputType.multiline,
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 14.w,
                          ),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.only(bottom: 11.w),
                            hintText: '#请输入您创建的话题，最多5字',
                            counterText: '',
                            hintStyle: TextStyle(
                              color: COLOR.color_8e8e93,
                              fontSize: 14.w,
                            ),
                            border: InputBorder.none,
                          ),
                          onChanged: (text) {
                            if (text.isNotEmpty) {
                              topicTxt = text;
                            }
                          },
                        ),
                      ),
                    ).marginOnly(top: 15.w),
                    Image.asset(
                      AppImagePath.community_dialog_submit,
                      width: 163.w,
                      height: 40.w,
                    ).marginOnly(top: 15.w).onOpaqueTap(() {
                      _addTopic(topicTxt);
                      topicEditingController.text = '';
                      Navigator.pop(context);
                    }),
                  ],
                ),
              ).marginOnly(top: 10.w),
            ],
          ),
        );
      },
    );
  }

  AppBar _buildAppBar() {
    return CommonAppbar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      title: Text(
        '选择话题',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.white,
          fontSize: 18.w,
        ),
      ),
      centerTitle: true,
    );
  }

  _buildHead() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: double.infinity,
          height: 56.w,
          alignment: Alignment.centerLeft,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                AppImagePath.community_topic_unselected,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Row(
            children: <Widget>[
              Image.asset(
                AppImagePath.community_topic_create,
                width: 88.w,
                height: 40.w,
              ),
              Text(
                '#请输入您创建的话题',
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: COLOR.color_8e8e93,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w500,
                ),
              ).marginOnly(left: 10.w),
            ],
          ).marginOnly(left: 10.w, right: 10.w),
        ).marginOnly(left: 10.w, top: 10.w, right: 10.w).onOpaqueTap(() {
          createTopicDialog();
        }),
        Wrap(
          spacing: 20.w,
          runSpacing: 0.w,
          children: createTopics.map((e) {
            return Padding(
              padding: EdgeInsets.only(top: 10.w),
              child: Text(
                '#${e.name}',
                style: TextStyle(
                  color: e.selected == true
                      ? COLOR.color_cea3ff
                      : COLOR.color_8e8e93,
                  fontSize: 13.w,
                  fontWeight: FontWeight.w500,
                ),
              ).onOpaqueTap(() {
                _notifyChanged(e.name ?? '');
              }),
            );
          }).toList(),
        ).marginOnly(left: 10.w, right: 10.w),
      ],
    ).sliver;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            _buildHead(),
          ];
        },
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: <Widget>[
            KeepAliveWrapper(
              child: RefreshIndicator(
                onRefresh: () => Future.sync(
                  () => _pagingController.refresh(),
                ),
                child: PagedListView<int, CommunityTopicModel>(
                  padding: EdgeInsets.only(top: 10.w, bottom: 60.w),
                  addAutomaticKeepAlives: true,
                  pagingController: _pagingController,
                  builderDelegate:
                      PagedChildBuilderDelegate<CommunityTopicModel>(
                    noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                    itemBuilder: (context, item, index) {
                      return Container(
                        width: double.infinity,
                        height: 56.w,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              item.selected == true
                                  ? AppImagePath.community_topic_selected
                                  : AppImagePath.community_topic_unselected,
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            ImageView(
                              src: item.logo ?? '',
                              width: 88.w,
                              height: 40.w,
                              borderRadius: BorderRadius.circular(3.w),
                            ),
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    '#${item.name}',
                                    style: TextStyle(
                                      color: COLOR.white,
                                      fontSize: 15.w,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Row(
                                    children: <Widget>[
                                      Text(
                                        '${Utils.numFmtCh(item.postNum ?? 0)}个帖子',
                                        style: TextStyle(
                                          color: COLOR.color_8e8e93,
                                          fontSize: 12.w,
                                        ),
                                      ),
                                      Text(
                                        '${Utils.numFmtCh(item.watchNum ?? 0)}浏览',
                                        style: TextStyle(
                                          color: COLOR.color_8e8e93,
                                          fontSize: 12.w,
                                        ),
                                      ).marginOnly(left: 16.w),
                                    ],
                                  ).marginOnly(top: 3.w),
                                ],
                              ).marginOnly(left: 10.w),
                            ),
                          ],
                        ).marginOnly(left: 10.w, right: 10.w),
                      )
                          .marginOnly(left: 10.w, right: 10.w, bottom: 10.w)
                          .onOpaqueTap(() {
                        _notifyItemChanged(index);
                      });
                    },
                  ),
                ),
              ),
            ),
            Image.asset(
              AppImagePath.community_release_submit,
              width: double.infinity,
              height: 45.w,
            )
                .marginOnly(
                    left: 10.w, bottom: kIsWeb ? 20.w : 15.w, right: 10.w)
                .onOpaqueTap(
              () async {
                var list = <CommunityTopicModel>[];
                for (int i = 0; i < createTopics.length; i++) {
                  if (createTopics[i].selected == true) {
                    list.add(createTopics[i]);
                  }
                }

                for (int i = 0; i < topics.length; i++) {
                  if (topics[i].selected == true) {
                    list.add(topics[i]);
                  }
                }
                widget.success(List<CommunityTopicModel>.from(list));
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
