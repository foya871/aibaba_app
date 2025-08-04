class HotItem {
  String hotTitle;
  int hotValue;
  int hotType;
  int associationId;
  String? associationName;

  HotItem({
    required this.hotTitle,
    required this.hotValue,
    required this.hotType,
    required this.associationId,
    required this.associationName,
  });

  factory HotItem.fromJson(Map<String, dynamic> json) {
    return HotItem(
      hotTitle: json['hotTitle'],
      hotValue: json['hotValue'],
      hotType: json['hotType'],
      associationId: json['associationId'],
      associationName: json['associationName'] ?? '',
    );
  }
}
