import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:short_video_mudle/short_video_mudle.dart';

import '../../utils/color.dart';
import '../../utils/enum.dart';
import '../../utils/utils.dart';

class NovelAudioPlayerController {
  _State? _state;

  Future<void>? stop() => _state?._player.stop();
  Future<void>? open(String url) => _state?._player.open(url);
  Future<void>? pause() => _state?._player.pause();
  Future<void>? play() => _state?._player.play();
}

class NovelAudioPlayer extends StatefulWidget {
  final VoidCallback? onTapNext;
  final VoidCallback? onTapPrev;
  final VoidCallback? onCompleted;
  final FutureOrValueCallback0<bool>? playChecker;
  final FutureOrValueCallback0<bool>? seekChecker;
  final NovelAudioPlayerController? controller;

  const NovelAudioPlayer({
    super.key,
    this.onTapNext,
    this.onTapPrev,
    this.onCompleted,
    this.playChecker,
    this.seekChecker,
    this.controller,
  });
  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<NovelAudioPlayer> {
  late final GenericMediaPlayer _player;
  var _postion = Duration.zero;
  var _duration = Duration.zero;
  var _bufferPostion = Duration.zero;
  var _playing = false;
  var _dragging = false;

  @override
  void initState() {
    super.initState();
    widget.controller?._state = this;
    _player = GenericMediaPlayer(
      option: GenericMediaPlayerOption(
        autoLoop: false,
        autoPlay: false,
        localServer:
            const GenericMediaPlayerLocalServerOption.audio(enable: false),
        onDuration: (v) {
          setState(() => _duration = v);
        },
        onPosition: (v) {
          if (_dragging) return;
          setState(() => _postion = v);
        },
        onPlayOrPaused: (v) {
          setState(() => _playing = v);
        },
        onCompleted: (v) {
          if (v) {
            widget.onCompleted?.call();
          }
        },
        onBuffer: (v) {
          setState(() => _bufferPostion = v);
        },
      ),
    );
  }

  @override
  void dispose() {
    if (widget.controller?._state == this) {
      widget.controller?._state = null;
    }
    _player.dispose();
    super.dispose();
  }

  // 不同时传入
  Future<void> _checkAndSeek({
    Duration? postion,
    Duration? offset,
  }) async {
    if (postion == null && offset == null) return;
    if (widget.seekChecker != null) {
      if (!await widget.seekChecker!()) {
        return;
      }
    }
    if (offset != null) {
      postion = _postion + offset;
      if (postion < Duration.zero) {
        postion = Duration.zero;
      } else if (postion > _duration) {
        postion = _duration - const Duration(milliseconds: 500);
      }
    }
    await _player.seek(postion!);
  }

  Widget _buildPostion() => Text(
        Utils.secondsToTime(_postion.inSeconds, defaultValue: '00:00'),
        style: TextStyle(
          fontSize: 12.w,
          color: COLOR.white.withValues(alpha: 0.5),
        ),
      );

  Widget _buildDuration() => Text(
        Utils.secondsToTime(_duration.inSeconds, defaultValue: '00:00'),
        style: TextStyle(
          fontSize: 12.w,
          color: COLOR.white.withValues(alpha: 0.5),
        ),
      );

  Widget _buildSeekBar() => Slider(
        activeColor: COLOR.themeSelectedColor,
        secondaryTrackValue: _bufferPostion.inMilliseconds.toDouble(),
        secondaryActiveColor: COLOR.themeSelectedColor.withValues(alpha: 0.3),
        inactiveColor: COLOR.color_666666,
        value: _postion.inMilliseconds.toDouble(),
        min: 0.0,
        max: _duration.inMilliseconds.toDouble(),
        onChangeStart: (_) {
          _dragging = true;
        },
        onChanged: (pos) {
          setState(() {
            _postion = Duration(milliseconds: pos.toInt());
          });
        },
        onChangeEnd: (v) async {
          _dragging = false;
          await _checkAndSeek(postion: _postion);
        },
      );

  Widget _buildPlayBack10() => IconButton(
        icon: Icon(Icons.replay_10, color: COLOR.white, size: 24.w),
        onPressed: () async {
          await _checkAndSeek(offset: const Duration(seconds: -10));
        },
      );

  Widget _buildPlayForward10() => IconButton(
        icon: Icon(Icons.forward_10, color: COLOR.white, size: 24.w),
        onPressed: () async {
          await _checkAndSeek(offset: const Duration(seconds: 10));
        },
      );

  Widget _buildSkipNext() => IconButton(
        icon: Icon(Icons.skip_next, color: COLOR.white, size: 30.w),
        onPressed: () async {
          // 处理下一节
          widget.onTapNext?.call();
        },
      );

  Widget _buildSkipPrev() => IconButton(
        icon: Icon(Icons.skip_previous, color: COLOR.white, size: 30.w),
        onPressed: () {
          // 处理上一节
          widget.onTapPrev?.call();
        },
      );

  Widget _buildPlaying() => IconButton(
        icon: Icon(
          _playing ? Icons.pause : Icons.play_arrow,
          color: COLOR.white,
          size: 50.w,
        ),
        onPressed: () async {
          if (!_playing && widget.playChecker != null) {
            if (!await widget.playChecker!()) {
              return;
            }
          }
          await _player.playOrPause();
        },
      );

  Widget _buildSeekBarRow() => Row(
        children: [
          _buildPostion(),
          Expanded(child: _buildSeekBar()),
          _buildDuration(),
        ],
      );

  Widget _buildOperationRow() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildPlayBack10(),
          _buildSkipPrev(),
          _buildPlaying(),
          _buildSkipNext(),
          _buildPlayForward10(),
        ],
      );

  @override
  Widget build(BuildContext context) => Container(
        color: COLOR.color_13141F,
        padding: EdgeInsets.only(
          left: 14.w,
          right: 14.w,
          top: 13.w,
          bottom: 25.w,
        ),
        child: Column(
          children: [
            _buildSeekBarRow(),
            _buildOperationRow(),
          ],
        ),
      );
}
