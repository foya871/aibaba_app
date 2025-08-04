import 'package:aibaba_app/components/comment_box/comment_models.dart';
import 'package:aibaba_app/model/comment/comment_dynamic_model.dart';
import 'package:aibaba_app/model/comment/comment_model.dart';

/// 统一评论适配器 - 提供一致的代码风格
///
/// 设计理念：
/// 1. 统一的API接口，避免团队成员各自实现
/// 2. 明确的转换意图，提高代码可读性
/// 3. 类型安全，编译时检查
/// 4. 易于扩展和维护
class CommentAdapter {
  const CommentAdapter._();

  /// 全局单例，确保团队使用统一实例
  static const CommentAdapter instance = CommentAdapter._();

  // ========== 视频评论适配 ==========

  /// 转换视频评论数据
  /// 使用示例：CommentAdapter.instance.fromVideoComment(model)
  CommentDisplayData fromVideoComment(CommentModel model) {
    return CommentDisplayData(
      id: model.id,
      commentId: model.commentId,
      parentId: model.parentId,
      avatar: model.logo,
      nickname: model.nickName,
      content: model.content,
      img: model.img,
      time: model.createdAt,
      replyCount: model.replyNum,
      replyToNickname:
          model.beUserName.isNotEmpty == true ? model.beUserName : null,
      replies: model.replyItems?.map((e) => fromVideoComment(e)).toList(),
    );
  }

  /// 批量转换视频评论数据
  /// 使用示例：CommentAdapter.instance.fromVideoComments(models)
  List<CommentDisplayData> fromVideoComments(List<CommentModel> models) {
    return models.map((model) => fromVideoComment(model)).toList();
  }

  /// 安全转换视频评论数据（处理null）
  /// 使用示例：CommentAdapter.instance.fromVideoCommentsSafely(nullableModels)
  List<CommentDisplayData> fromVideoCommentsSafely(List<CommentModel>? models) {
    return models != null ? fromVideoComments(models) : [];
  }

  // ========== 社区评论适配 ==========

  /// 转换社区评论数据
  /// 使用示例：CommentAdapter.instance.fromCommunityComment(model)
  CommentDisplayData fromCommunityComment(CommentDynamicModel model) {
    return CommentDisplayData(
      id: model.id ?? '',
      commentId: model.commentId ?? 0,
      parentId: model.parentId ?? 0,
      avatar: model.logo ?? '',
      nickname: model.nickName ?? '',
      content: model.content ?? '',
      img: model.img,
      time: model.createdAt ?? '',
      replyCount: model.replyNum ?? 0,
      replyToNickname:
          model.beUserName?.isNotEmpty == true ? model.beUserName : null,
    );
  }

  /// 批量转换社区评论数据
  /// 使用示例：CommentAdapter.instance.fromCommunityComments(models)
  List<CommentDisplayData> fromCommunityComments(
      List<CommentDynamicModel> models) {
    return models.map((model) => fromCommunityComment(model)).toList();
  }

  /// 安全转换社区评论数据（处理null）
  /// 使用示例：CommentAdapter.instance.fromCommunityCommentsSafely(nullableModels)
  List<CommentDisplayData> fromCommunityCommentsSafely(
      List<CommentDynamicModel>? models) {
    return models != null ? fromCommunityComments(models) : [];
  }

  // ========== 通用Map数据适配 ==========

  /// 从Map转换评论数据（通用格式）
  /// 使用示例：CommentAdapter.instance.fromMap(apiData)
  CommentDisplayData fromMap(Map<String, dynamic> data) {
    return CommentDisplayData.fromMap(data);
  }

  /// 批量从Map转换评论数据
  /// 使用示例：CommentAdapter.instance.fromMaps(apiDataList)
  List<CommentDisplayData> fromMaps(List<Map<String, dynamic>> dataList) {
    return dataList.map((data) => fromMap(data)).toList();
  }

  /// 安全从Map转换评论数据（处理null）
  /// 使用示例：CommentAdapter.instance.fromMapsSafely(nullableApiData)
  List<CommentDisplayData> fromMapsSafely(
      List<Map<String, dynamic>>? dataList) {
    return dataList != null ? fromMaps(dataList) : [];
  }

  /// 从Map转换视频评论数据（特定格式）
  /// 使用示例：CommentAdapter.instance.fromVideoApiData(videoApiData)
  CommentDisplayData fromVideoApiData(Map<String, dynamic> data) {
    return CommentDisplayData(
      id: data['id'] ?? '',
      commentId: data['commentId'] ?? 0,
      parentId: data['parentId'] ?? 0,
      avatar:
          data['userAvatar']?.toString() ?? data['avatar']?.toString() ?? '',
      nickname:
          data['userName']?.toString() ?? data['nickname']?.toString() ?? '',
      content: data['content']?.toString() ?? data['text']?.toString() ?? '',
      time: data['createTime']?.toString() ?? data['time']?.toString() ?? '',
      replyCount: data['replyCount'] ?? data['replyNum'] ?? 0,
      replyToNickname: data['replyToUserName']?.toString(),
    );
  }

  /// 批量从视频API数据转换
  /// 使用示例：CommentAdapter.instance.fromVideoApiDataList(videoApiDataList)
  List<CommentDisplayData> fromVideoApiDataList(
      List<Map<String, dynamic>> dataList) {
    return dataList.map((data) => fromVideoApiData(data)).toList();
  }

  /// 从Map转换社区评论数据（特定格式）
  /// 使用示例：CommentAdapter.instance.fromCommunityApiData(communityApiData)
  CommentDisplayData fromCommunityApiData(Map<String, dynamic> data) {
    return CommentDisplayData(
      id: data['id'] ?? '',
      commentId: data['commentId'] ?? 0,
      parentId: data['parentId'] ?? 0,
      avatar:
          data['userAvatar']?.toString() ?? data['avatar']?.toString() ?? '',
      nickname:
          data['userName']?.toString() ?? data['nickname']?.toString() ?? '',
      content: data['content']?.toString() ?? data['text']?.toString() ?? '',
      time: data['createTime']?.toString() ?? data['time']?.toString() ?? '',
      replyCount: data['replyCount'] ?? data['replyNum'] ?? 0,
      replyToNickname: data['replyToUserName']?.toString(),
    );
  }

  /// 批量从社区API数据转换
  /// 使用示例：CommentAdapter.instance.fromCommunityApiDataList(communityApiDataList)
  List<CommentDisplayData> fromCommunityApiDataList(
      List<Map<String, dynamic>> dataList) {
    return dataList.map((data) => fromCommunityApiData(data)).toList();
  }
}

/// 适配器便捷访问
///
/// 使用示例：
/// ```dart
/// // 简短的访问方式
/// final comments = adapter.fromVideoComments(models);
/// ```
const adapter = CommentAdapter.instance;

/// 团队代码规范示例
/// 
/// ```dart
/// class VideoCommentController extends BaseCommentController {
///   @override
///   Future<void> loadComments(int page) async {
///     final result = await Api.getVideoComment(videoId: videoId, page: page);
///     
///     // ✅ 统一的团队代码风格
///     final comments = CommentAdapter.instance.fromVideoCommentsSafely(result);
///     // 或使用便捷访问
///     final comments = adapter.fromVideoCommentsSafely(result);
///     
///     appendPage(comments, nextPageKey);
///   }
/// }
/// 
/// class CommunityCommentController extends BaseCommentController {
///   @override
///   Future<void> loadComments(int page) async {
///     final result = await Api.getCommentList(dynamicId: dynamicId, page: page);
///     
///     // ✅ 统一的团队代码风格  
///     final comments = CommentAdapter.instance.fromCommunityCommentsSafely(result);
///     
///     appendPage(comments, nextPageKey);
///   }
/// }
/// ```

/// 适配器优势说明
/// 
/// 🎯 **统一代码风格**
/// - 所有团队成员使用相同的API
/// - 避免每个人都有不同的实现方式
/// - 代码review时更容易理解和维护
/// 
/// 📖 **提高可读性**
/// - 方法名清晰表达转换意图
/// - fromVideoComment vs fromCommunityComment 一目了然
/// - 减少认知负担，新人更容易上手
/// 
/// 🔒 **类型安全**
/// - 编译时检查，减少运行时错误
/// - 明确的输入输出类型
/// - IDE自动补全和类型提示
/// 
/// 🛠️ **易于维护**
/// - 集中管理数据转换逻辑
/// - 统一修改转换规则
/// - 版本升级时只需更新适配器
/// 
/// 🎨 **灵活配置**
/// - 可以为不同场景提供专门的转换方法
/// - 支持自定义转换逻辑
/// - 易于添加新的数据源支持 