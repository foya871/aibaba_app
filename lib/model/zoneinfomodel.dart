class ZoneInfoModel {
  final String id;
  final int zoneId;
  final String zoneTitle;
  final int classifyId;
  final int sortNum;
  final int videoNum;
  final bool status;
  final String createdAt;
  final String updatedAt;
  bool isAd;
  ZoneInfoModel({
    required this.id,
    required this.zoneId,
    required this.zoneTitle,
    required this.classifyId,
    required this.sortNum,
    required this.videoNum,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.isAd = false, // 可选参数，默认值为 false
  });

  factory ZoneInfoModel.fromJson(Map<String, dynamic> json) {
    return ZoneInfoModel(
      id: json['id'] as String,
      zoneId: json['zoneId'] as int,
      zoneTitle: json['zoneTitle'] as String,
      classifyId: json['classifyId'] as int,
      sortNum: json['sortNum'] as int,
      videoNum: json['videoNum'] as int,
      status: json['status'] as bool,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'zoneId': zoneId,
      'zoneTitle': zoneTitle,
      'classifyId': classifyId,
      'sortNum': sortNum,
      'videoNum': videoNum,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  @override
  String toString() {
    return 'ZoneInfoModel(id: $id, zoneId: $zoneId, zoneTitle: $zoneTitle, '
        'classifyId: $classifyId, sortNum: $sortNum, videoNum: $videoNum, '
        'status: $status,  createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}