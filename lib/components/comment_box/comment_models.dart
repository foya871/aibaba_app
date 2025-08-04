import 'package:aibaba_app/components/ad/ad_info_model.dart';
import 'package:flutter/material.dart';

/// 评论显示数据模型 - UI层统一使用的数据格式
class CommentDisplayData {
  final String id; // 评论ID
  final int commentId; // 评论ID（与后端接口对应）
  int parentId; // 父评论ID，0表示一级评论
  final String avatar; // 用户头像
  final String nickname; // 用户昵称
  final String content; // 评论内容
  final String? img; // 评论图片
  final String time; // 评论时间
  final int replyCount; // 回复数量
  final String? replyToNickname; // 回复对象昵称（二级评论）
  final List<CommentDisplayData>? replies; // 回复列表（可选，用于缓存）
  final AdInfoModel? adInfo; // 广告信息，不为null则为广告

  CommentDisplayData({
    required this.id,
    required this.commentId,
    required this.parentId,
    required this.avatar,
    required this.nickname,
    required this.content,
    this.img,
    required this.time,
    required this.replyCount,
    this.replyToNickname,
    this.replies,
    this.adInfo,
  });

  /// 创建评论的副本，用于更新特定字段
  CommentDisplayData copyWith({
    String? id,
    int? commentId,
    int? parentId,
    String? avatar,
    String? nickname,
    String? content,
    String? img,
    String? time,
    int? replyCount,
    String? replyToNickname,
    List<CommentDisplayData>? replies,
    AdInfoModel? adInfo,
  }) {
    return CommentDisplayData(
      id: id ?? this.id,
      commentId: commentId ?? this.commentId,
      parentId: parentId ?? this.parentId,
      avatar: avatar ?? this.avatar,
      nickname: nickname ?? this.nickname,
      content: content ?? this.content,
      img: img ?? this.img,
      time: time ?? this.time,
      replyCount: replyCount ?? this.replyCount,
      replyToNickname: replyToNickname ?? this.replyToNickname,
      replies: replies ?? this.replies,
      adInfo: adInfo ?? this.adInfo,
    );
  }

  /// 判断是否为一级评论
  bool get isTopLevel => parentId == 0;

  /// 判断是否为回复评论
  bool get isReply => !isTopLevel;

  /// 判断是否为广告
  bool get isAd => adInfo != null;

  factory CommentDisplayData.fromMap(Map<String, dynamic> map) {
    return CommentDisplayData(
      id: map['id']?.toString() ?? '',
      commentId: map['commentId'] ?? 0,
      parentId: map['parentId'] ?? 0,
      avatar: map['avatar']?.toString() ?? '',
      nickname: map['nickname']?.toString() ?? '',
      content: map['content']?.toString() ?? '',
      img: map['img']?.toString(),
      time: map['time']?.toString() ?? '',
      replyCount: map['replyCount'] ?? 0,
      replyToNickname: map['replyToNickname']?.toString(),
      adInfo:
          map['adInfo'] != null ? AdInfoModel.fromJson(map['adInfo']) : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'commentId': commentId,
      'parentId': parentId,
      'avatar': avatar,
      'nickname': nickname,
      'content': content,
      'time': time,
      'replyCount': replyCount,
      'replyToNickname': replyToNickname,
      'adInfo': adInfo?.toJson(),
    };
  }
}

/// 评论配置类
class CommentConfig {
  final int defaultReplyCount;
  final EdgeInsets padding;

  const CommentConfig({
    this.defaultReplyCount = 2,
    this.padding = const EdgeInsets.all(0),
  });

  /// 创建配置的副本，用于更新特定字段
  CommentConfig copyWith({
    int? defaultReplyCount,
    EdgeInsets? padding,
  }) {
    return CommentConfig(
      defaultReplyCount: defaultReplyCount ?? this.defaultReplyCount,
      padding: padding ?? this.padding,
    );
  }
}

/// 评论项回调 - 专门用于CommentItemWidget
class CommentItemCallbacks {
  /// 点击评论时的回调，传递完整的评论数据
  final Function()? onCommentTap;

  /// 点击回复时的回调，传递要回复的评论数据
  final Function(CommentDisplayData topComment, CommentDisplayData comment)?
      onReplyTap;

  /// 切换全部回复展开/折叠状态的回调
  final Function(int commentId)? onToggleAllReplyExpansion;

  /// 显示回复状态的回调
  final Function(int commentId)? onOpenReplyExpansion;

  const CommentItemCallbacks({
    this.onCommentTap,
    this.onReplyTap,
    this.onToggleAllReplyExpansion,
    this.onOpenReplyExpansion,
  });
}

/// 扩展回调函数以支持分页
class CommentBoxCallbacks {
  final void Function()? onCommentTap;
  final void Function(
      CommentDisplayData topComment, CommentDisplayData comment)? onReplyTap;
  final Future<void> Function(int commentId)? loadReplies;
  final Future<void> Function(int page)? onLoadPage;

  const CommentBoxCallbacks({
    this.onCommentTap,
    this.onReplyTap,
    this.loadReplies,
    this.onLoadPage,
  });
}
