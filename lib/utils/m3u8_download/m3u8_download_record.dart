import 'package:hive_ce/hive.dart';
import 'package:path/path.dart' as p;
import 'package:aibaba_app/model/community/community_model.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../env/environment_service.dart';
import '../../model/video/video_detail_model.dart';
import '../../model/video_base_model.dart';
import '../enum.dart';
import '../utils.dart';

class M3u8DownloadRecord extends HiveObject implements IM3u8DownloadRecord {
  DateTime createdAt;
  int videoId;
  int playTime;
  String videoUrl;
  String authKey;
  String cover;
  String title;
  VideoTypeEnum videoType;
  double price;
  String filenameWithoutExtension;
  M3u8DownloadRecordState state;
  String stateDesc;
  String id;
  String downloadFilepath;
  int watchNum;
  int videoMark;

  // @HiveField(15)
  // int likeNum;

  M3u8DownloadRecord({
    required this.videoId,
    this.playTime = 0,
    required this.videoUrl,
    required this.authKey,
    required this.cover,
    this.title = '',
    required this.videoType,
    this.price = 0.0,
    required this.state,
    this.stateDesc = '',
    required this.id,
    required this.downloadFilepath,
    required this.watchNum,
    this.filenameWithoutExtension = '',
    this.videoMark = 0,
  }) : createdAt = DateTime.now();

  String getFilenameWithoutExtension() {
    if (filenameWithoutExtension.isNotEmpty) return filenameWithoutExtension;
    if (title.isNotEmpty == true) {
      final basename = p.basenameWithoutExtension(title);
      const nameLenMax = 150;
      if (basename.length > nameLenMax) {
        return basename.substring(0, nameLenMax);
      }
      return basename;
    }
    return Utils.md5String(videoUrl);
  }

  Uri? get fullUrl =>
      Uri.parse("${Environment.kbaseAPI}m3u8/decode/by/id?videoId=$videoId");

  M3u8DownloadRecord.videoDetail(VideoDetail detail,
      {this.filenameWithoutExtension = ''})
      : createdAt = DateTime.now(),
        videoId = detail.videoId!,
        playTime = detail.playTime!,
        videoUrl = detail.videoUrl!,
        authKey = '',
        cover = detail.hCover,
        title = detail.title!,
        videoType = detail.videoType!,
        price = detail.price!,
        id = '',
        state = M3u8DownloadRecordStateEnum.waiting,
        stateDesc = '',
        downloadFilepath = '',
        watchNum = detail.fakeWatchNum!,
        videoMark = detail.videoMark ?? 1;

  M3u8DownloadRecord.videoBase(VideoBaseModel base,
      {this.filenameWithoutExtension = ''})
      : createdAt = DateTime.now(),
        videoId = base.videoId!,
        playTime = base.playTime!,
        videoUrl = base.videoUrl!,
        authKey = '',
        cover = base.hCover,
        title = base.title!,
        videoType = base.videoType!,
        price = base.price!,
        id = '',
        state = M3u8DownloadRecordStateEnum.waiting,
        stateDesc = '',
        downloadFilepath = '',
        watchNum = base.fakeWatchNum!,
        videoMark = base.videoMark ?? 1;

  M3u8DownloadRecord.communityDetail(CommunityModel detail,
      {this.filenameWithoutExtension = ''})
      : createdAt = DateTime.now(),
        videoId = detail.dynamicId!,
        playTime = detail.videoContent!.video!.playTime!,
        videoUrl = detail.videoContent!.video!.playPath,
        authKey = '',
        cover = detail.coverImg,
        title = detail.title ?? '',
        videoType = detail.dynamicMark!,
        price = detail.price!,
        id = '',
        state = M3u8DownloadRecordStateEnum.waiting,
        stateDesc = '',
        downloadFilepath = '',
        watchNum = detail.watchNum ?? 0,
        videoMark = 0;

  @override
  DateTime getCreatedAt() => createdAt;

  @override
  String getDownloadFilePath() => downloadFilepath;

  @override
  Uri? getFullUrl() => fullUrl;

  @override
  int getPlayTime() => playTime;

  @override
  M3u8DownloadRecordState getState() => state;

  @override
  String getStateDesc() => stateDesc;

  @override
  int getVideoId() => videoId;

  @override
  void setDownloadFilePath(String filepath) => downloadFilepath = filepath;

  @override
  void setState(M3u8DownloadRecordState state, [String? stateDesc]) {
    this.state = state;
    if (stateDesc != null) this.stateDesc = stateDesc;
  }
}
