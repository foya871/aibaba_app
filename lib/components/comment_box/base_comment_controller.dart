import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:aibaba_app/components/ad/ad_enum.dart';
import 'package:aibaba_app/components/ad/ad_utils.dart';
import 'comment_models.dart';

/// 抽象评论控制器基类 - 定义通用的UI状态管理
abstract class BaseCommentController<T> extends ChangeNotifier {
  /// 目标ID (videoId, dynamicId 等)
  final int targetId;

  /// 分页控制器 - 用于 PagedSliverList
  late final PagingController<int, CommentDisplayData> _pagingController;
  PagingController<int, CommentDisplayData> get pagingController =>
      _pagingController;

  /// 非分页评论列表 - 用于普通 ListView
  List<CommentDisplayData> _comments = [];
  List<CommentDisplayData> get comments => _comments;

  /// 回复列表缓存 - 按评论ID存储回复列表
  final Map<int, List<CommentDisplayData>> _repliesCache = {};

  /// 当前回复的评论
  CommentDisplayData? _currentReplyComment;
  CommentDisplayData? get currentReplyComment => _currentReplyComment;

  /// 是否显示回复列表
  final Map<int, bool> _expandedReplies = {};
  bool isReplyExpanded(int commentId) => _expandedReplies[commentId] ?? false;

  /// 是否展开全部回复（区分显示少量回复还是全部回复）
  final Map<int, bool> _allRepliesExpanded = {};
  bool isAllRepliesExpanded(int commentId) =>
      _allRepliesExpanded[commentId] ?? false;

  /// 模式选择
  bool _isPagingMode = false;
  bool get isPagingMode => _isPagingMode;

  /// 加载状态
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  /// 配置参数
  final int pageSize;
  final int firstPageKey;

  BaseCommentController({
    required this.targetId,
    this.pageSize = 20,
    this.firstPageKey = 1,
  }) {
    _initializePagingController();
  }

  /// 初始化分页控制器
  void _initializePagingController() {
    _pagingController = PagingController<int, CommentDisplayData>(
      firstPageKey: firstPageKey,
    );

    _pagingController.addPageRequestListener(_handlePageRequest);
  }

  /// 设置为分页模式
  void enablePagingMode({
    Future<void> Function(int page)? onLoadPage,
  }) {
    _isPagingMode = true;

    // 如果提供了onLoadPage回调，更新分页控制器
    if (onLoadPage != null) {
      _onLoadPage = onLoadPage;
      _updatePagingControllerListener();
    }

    notifyListeners();
  }

  /// 数据加载回调
  Future<void> Function(int page)? _onLoadPage;

  /// 更新分页控制器的监听器
  void _updatePagingControllerListener() {
    // 移除旧的监听器
    _pagingController.removePageRequestListener(_handlePageRequest);
    // 添加新的监听器
    _pagingController.addPageRequestListener(_handlePageRequest);
  }

  /// 处理分页请求
  Future<void> _handlePageRequest(int pageKey) async {
    try {
      if (_onLoadPage != null) {
        await _onLoadPage!(pageKey);
      } else {
        await loadComments(pageKey);
      }
    } catch (error) {
      _pagingController.error = error;
    }
  }

  /// 设置为列表模式
  void enableListMode() {
    _isPagingMode = false;
    notifyListeners();
  }

  /// 获取当前有效的评论列表
  List<CommentDisplayData> get effectiveComments {
    if (_isPagingMode) {
      return _pagingController.itemList ?? [];
    } else {
      return _comments;
    }
  }

  /// 获取包含广告的评论列表
  List<CommentDisplayData> get commentsWithAd {
    final adInfo = adHelper.getAdInfo(AdApiType.COMMENT_TEXT);
    if (adInfo == null) return effectiveComments;

    // 创建广告评论数据
    final adComment = CommentDisplayData(
      id: 'ad_${adInfo.adId}',
      commentId: -1,
      parentId: 0,
      avatar: adInfo.adImage,
      nickname: adInfo.adName,
      content: adInfo.adDescription ?? '',
      time: '',
      replyCount: 0,
      adInfo: adInfo,
    );

    return [adComment, ...effectiveComments];
  }

  /// 为分页模式添加广告到第一页
  void _addAdToFirstPage() {
    if (!_isPagingMode) return;

    final adInfo = adHelper.getAdInfo(AdApiType.COMMENT_TEXT);
    if (adInfo == null) return;

    // 获取当前分页数据
    final currentItems = _pagingController.itemList ?? [];

    // 如果第一项已经是广告，则不重复添加
    if (currentItems.isNotEmpty && currentItems.first.isAd) return;

    // 创建广告评论数据
    final adComment = CommentDisplayData(
      id: adInfo.adId,
      commentId: -1,
      parentId: 0,
      avatar: adInfo.adImage,
      nickname: adInfo.adName,
      content: adInfo.adDescription ?? '',
      time: '',
      replyCount: 0,
      adInfo: adInfo,
    );

    // 插入广告到第一项
    currentItems.insert(0, adComment);
    _pagingController.itemList = currentItems;
  }

  /// 设置加载状态
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// 初始化评论列表（列表模式）
  void initComments(List<CommentDisplayData> initialComments) {
    if (_isPagingMode) {
      // 分页模式：清空并添加到分页控制器
      _pagingController.refresh();
      if (initialComments.isNotEmpty) {
        _pagingController.appendPage(initialComments, firstPageKey + 1);
        _addAdToFirstPage();
      } else {
        _pagingController.appendLastPage([]);
        _addAdToFirstPage();
      }
    } else {
      // 列表模式：直接设置列表
      _comments = List.from(initialComments);
    }
    notifyListeners();
  }

  /// 添加分页数据（分页模式）
  void appendPage(List<CommentDisplayData> newComments, int? nextPageKey) {
    if (_isPagingMode) {
      if (nextPageKey != null) {
        _pagingController.appendPage(newComments, nextPageKey);
      } else {
        _pagingController.appendLastPage(newComments);
      }
    } else {
      // 列表模式：追加到现有列表
      _comments.addAll(newComments);
      notifyListeners();
    }
  }

  /// 添加单个评论到UI
  void addCommentToUI(CommentDisplayData comment) {
    if (comment.isTopLevel) {
      // 一级评论
      if (_isPagingMode) {
        final currentItems = _pagingController.itemList ?? [];
        currentItems.insert(0, comment);
        _pagingController.itemList = currentItems;
      } else {
        _comments.insert(0, comment);
      }
    } else {
      // 二级回复
      _addReplyToParent(comment);
      openReplyExpansion(comment.parentId);
    }
    notifyListeners();
  }

  /// 添加回复到父评论
  void _addReplyToParent(CommentDisplayData reply) {
    final parentId = reply.parentId;

    // 获取或创建回复列表
    if (!_repliesCache.containsKey(parentId)) {
      _repliesCache[parentId] = [];
    }

    // 添加回复到列表开头
    _repliesCache[parentId]!.insert(0, reply);

    // 更新父评论的回复数量
    _updateParentReplyCount(parentId, increment: 1);
  }

  /// 更新父评论的回复数量
  void _updateParentReplyCount(int parentId, {int? count, int? increment}) {
    // 更新主列表中的父评论
    final currentComments = effectiveComments;
    final parentIndex = currentComments.indexWhere(
      (comment) => comment.commentId == parentId,
    );

    if (parentIndex == -1) {
      return;
    }

    final parent = currentComments[parentIndex];
    final updatedParent = parent.copyWith(
      replyCount: count ?? parent.replyCount + (increment ?? 0),
    );

    if (_isPagingMode) {
      final items = _pagingController.itemList!;
      items[parentIndex] = updatedParent;
      _pagingController.itemList = items;
    } else {
      _comments[parentIndex] = updatedParent;
    }
  }

  /// 刷新评论列表
  void refreshComments() {
    if (_isPagingMode) {
      _pagingController.refresh();
    } else {
      // 列表模式需要重新加载数据
      loadInitialComments();
    }
  }

  /// 获取指定评论的回复列表
  List<CommentDisplayData> getReplies(int commentId) {
    return _repliesCache[commentId] ?? [];
  }

  /// 获取回复缓存（用于子类访问）
  Map<int, List<CommentDisplayData>> get repliesCache => _repliesCache;

  /// 刷新回复列表
  void refreshReplies(int commentId, List<CommentDisplayData> replies) {
    _repliesCache[commentId] = List.from(replies);
    _updateParentReplyCount(commentId, count: replies.length);
    notifyListeners();
  }

  /// 添加回复到指定评论
  void addReply(int commentId, CommentDisplayData reply) {
    // 获取或创建回复列表
    if (!_repliesCache.containsKey(commentId)) {
      _repliesCache[commentId] = [];
    }

    // 添加回复到列表开头
    _repliesCache[commentId]!.insert(0, reply);

    // 更新父评论的回复数量
    _updateParentReplyCount(commentId, increment: 1);

    notifyListeners();
  }

  /// 展开回复列表
  void openReplyExpansion(int commentId) {
    _expandedReplies[commentId] = true;
    notifyListeners();
  }

  /// 收起回复列表
  void closeReplyExpansion(int commentId) {
    _expandedReplies[commentId] = false;
    _allRepliesExpanded[commentId] = false;
    notifyListeners();
  }

  /// 切换全部回复展开状态
  void toggleAllReplyExpansion(int commentId) {
    _allRepliesExpanded[commentId] = !isAllRepliesExpanded(commentId);
    notifyListeners();
  }

  /// 设置当前回复的评论
  void setCurrentReplyComment(CommentDisplayData? comment) {
    _currentReplyComment = comment;
    notifyListeners();
  }

  /// 清空所有数据
  void clear() {
    _comments.clear();
    _repliesCache.clear();
    _expandedReplies.clear();
    _allRepliesExpanded.clear();
    _currentReplyComment = null;

    if (_isPagingMode) {
      _pagingController.refresh();
    }

    notifyListeners();
  }

  @override
  void dispose() {
    _pagingController.dispose();
    clear();
    super.dispose();
  }

  // ========== 抽象方法 - 需要子类实现 ==========

  /// 加载评论数据 - 分页加载
  /// [page] 页码，从firstPageKey开始
  Future<void> loadComments(int page);

  /// 加载初始评论数据 - 列表模式使用
  Future<void> loadInitialComments() async {
    _setLoading(true);
    try {
      await loadComments(firstPageKey);
    } finally {
      _setLoading(false);
    }
  }

  /// 发送评论
  /// [comment] 评论内容
  /// 返回是否成功
  Future<bool> sendComment({
    required T comment,
  });

  /// 加载指定评论的回复列表
  /// [commentId] 评论ID
  Future<void> loadReplies(int commentId);

  /// 点赞评论（可选实现）
  Future<bool> likeComment(int commentId, bool toLike) async {
    // 默认实现返回false，子类可以覆盖
    return false;
  }

  /// 删除评论（可选实现）
  Future<bool> deleteComment(int commentId) async {
    // 默认实现返回false，子类可以覆盖
    return false;
  }
}
