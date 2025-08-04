/*
 * @Author: wdz
 * @Date: 2025-06-14 09:17:14
 * @LastEditTime: 2025-06-20 11:40:54
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/model/collection/collection_model.dart
 */
import '../axis_cover.dart';

class CollectionResponse {
  final CollectionData data;

  CollectionResponse({
    required this.data,
  });

  factory CollectionResponse.fromJson(Map<String, dynamic> json) {
    return CollectionResponse(
      data: CollectionData.fromJson(json['data']),
    );
  }
}

class CollectionData {
  final int total;
  final List<CollectionItem> data;
  final String domain;

  CollectionData({
    required this.total,
    required this.data,
    required this.domain,
  });

  factory CollectionData.fromJson(Map<String, dynamic> json) {
    return CollectionData(
      total: json['total'],
      data: (json['data'] as List)
          .map((item) => CollectionItem.fromJson(item))
          .toList(),
      domain: json['domain'],
    );
  }
}

class CollectionItem extends AxisCover {
  final int collectionId;
  final String collectionName;
  final String collectionLogo;
  final String collectionCoverImg;
  final int price;
  final int incomeCount;
  final int fakeWatchNum;
  final String createdAt;
  final bool isLock;
  final int payVideoNum;
  final int vipVideoNum;
  final int totalPrice;
  CollectionItem({
    required this.collectionId,
    required this.collectionName,
    required this.collectionLogo,
    required this.collectionCoverImg,
    required this.price,
    required this.incomeCount,
    required this.fakeWatchNum,
    required this.createdAt,
    required this.isLock,
    required this.payVideoNum,
    required this.vipVideoNum,
    required this.totalPrice,
  });

  factory CollectionItem.fromJson(Map<String, dynamic> json) {
    return CollectionItem(
      collectionId: json['collectionId'] ?? 0,
      collectionName: json['collectionName'] ?? "",
      collectionLogo: json['collectionLogo'] ?? "",
      collectionCoverImg: json['collectionCoverImg'] ?? "",
      price: json['price'] ?? 0,
      incomeCount: json['incomeCount'] ?? 0,
      fakeWatchNum: json['fakeWatchNum'] ?? 0,
      createdAt: json['createdAt'] ?? "",
      isLock: json['isLock'] ?? false,
      payVideoNum: json['payVideoNum'] ?? 0,
      vipVideoNum: json['vipVideoNum'] ?? 0,
      totalPrice: json['totalPrice'] ?? 0,
    );
  }

  // 获取完整的Logo图片URL
  String getFullLogoUrl(String domain) {
    return '$domain$collectionLogo';
  }

  // 获取完整的封面图片URL
  String getFullCoverUrl(String domain) {
    return '$domain$collectionCoverImg';
  }

  @override
  String get hCover => collectionCoverImg ?? '';

  @override
  String get vCover => collectionCoverImg ?? '';

  bool get isVideAdMark => collectionId == -999;
  // 修复后的命名构造函数（重定向构造函数）
  CollectionItem.ad()
      : this(
          collectionId: -999,
          collectionName: "",
          collectionLogo: "",
          collectionCoverImg: "",
          price: 0,
          incomeCount: 0,
          fakeWatchNum: 0,
          createdAt: "",
          isLock: false,
          payVideoNum: 0,
          vipVideoNum: 0,
          totalPrice: 0,
        );
}
