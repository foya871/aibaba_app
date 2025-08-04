/*
 * @Author: wdz
 * @Date: 2025-04-14 10:49:17
 * @LastEditTime: 2025-07-08 09:51:31
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/utils/ad_utils.dart
 */
import 'package:aibaba_app/components/ad/ad_enum.dart';

import '../components/ad/ad_utils.dart';

// class InsertAdPlaceHolderModel {
//   final AdApiType place;
//   InsertAdPlaceHolderModel(this.place);
// }

typedef StationOrAdPlaceHolderModel = dynamic;
typedef VideoBaseOrAdPlaceHolderModel = dynamic;

// abstract class AdUtils {
//   static const adModelIndex = -1;

//   static bool isAdModelIndex(int i) => i == adModelIndex;

//   static int interval(AdApiType place) {
//     final info = adHelper.getAdLoadInOrder(place);
//     if (info.isEmpty) return 0;
//     return adHelper.getInsertIntervalWeight(place);
//   }

//   static int withAdLength(int modelsLength, {required int interval}) {
//     if (interval == 0) return modelsLength;
//     return modelsLength + modelsLength ~/ interval;
//   }

//   static int buildIndexToModelIndex(int buildIndex, {required int interval}) {
//     if (interval == 0) return buildIndex;
//     if ((buildIndex + 1) % (interval + 1) == 0) {
//       return adModelIndex;
//     }
//     return buildIndex - (buildIndex ~/ (interval + 1));
//   }

//   static dynamic modelByBuildIndex<T>(int buildIndex,
//       {required List<T> models,
//       required int interval,
//       required AdApiType place}) {
//     final modelIndex = buildIndexToModelIndex(buildIndex, interval: interval);
//     final isAd = isAdModelIndex(modelIndex);
//     return isAd ? InsertAdPlaceHolderModel(place) : models[modelIndex];
//   }
// }
