enum CoverImgAxis { horizontal, vertical }

/// 封面防线
abstract class AxisCover {
  String get hCover;
  String get vCover;
  String coverByAxis(CoverImgAxis axis) =>
      axis == CoverImgAxis.horizontal ? hCover : vCover;
}
