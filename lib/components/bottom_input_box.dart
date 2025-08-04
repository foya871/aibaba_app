import 'package:aibaba_app/components/image_upload/image_comm.dart';
import 'package:aibaba_app/components/image_view.dart';
import 'package:aibaba_app/generate/app_image_path.dart';
import 'package:aibaba_app/utils/color.dart';
import 'package:short_video_mudle/short_video_mudle.dart';
import 'package:aibaba_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomInputBox extends StatefulWidget {
  final Future<bool> Function(String text, String? image)? onSend;
  final void Function(bool isLike)? onLike;

  final String hintText;

  final String? initialImage;

  final bool isShowLike;
  final bool isLike;
  final int fakeLikes;

  const BottomInputBox({
    super.key,
    this.onSend,
    this.hintText = '请输入…',
    this.initialImage,
    this.isShowLike = true,
    this.isLike = false,
    this.fakeLikes = 0,
    this.onLike,
  });

  @override
  State<BottomInputBox> createState() => _BottomInputBoxState();
}

class _BottomInputBoxState extends State<BottomInputBox> {
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  String? _image;
  bool _showInput = false;

  @override
  void initState() {
    super.initState();
    _image = widget.initialImage;
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    setState(() {
      _showInput =
          (_image != null && _image!.isNotEmpty) || _focusNode.hasFocus;
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _handleSend() async {
    final text = _textController.text.trim();
    final result = await widget.onSend?.call(text, _image);
    if (result == false) {
      return;
    }
    _textController.clear();

    _focusNode.unfocus();
    setState(() {
      _image = null;
      _showInput = false;
    });
  }

  void _handleImageChange(String? img) {
    setState(() {
      _image = img;
      _showInput =
          (_image != null && _image!.isNotEmpty) || _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isShowLike) {
      return _showInput ? _buildExpandedInput() : _buildCollapsedInput();
    }
    return Container(
      padding: EdgeInsets.only(left: 10.w, top: 7.w, bottom: 7.w),
      color: COLOR.color_2D2D2D,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              child:
                  _showInput ? _buildExpandedInput() : _buildCollapsedInput()),
          Column(
            children: <Widget>[
              Image.asset(
                widget.isLike == true
                    ? AppImagePath.community_praise
                    : AppImagePath.community_praise_no,
                width: 16.w,
                height: 16.w,
              ),
              Text(
                Utils.numFmtCh(widget.fakeLikes),
                style: TextStyle(
                  color: COLOR.color_8e8e93,
                  fontSize: 13.w,
                ),
              ),
            ],
          ).paddingHorizontal(10.w).onOpaqueTap(() {
            widget.onLike?.call(widget.isLike);
          }),
        ],
      ),
    );
  }

  Widget _buildCollapsedInput() {
    return Container(
      height: 35.w,
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.only(left: 15.w, right: 10.w),
      decoration: BoxDecoration(
        color: COLOR.white_10,
        borderRadius: BorderRadius.circular(18.w),
      ),
      child: Row(
        children: <Widget>[
          ImageComm(
            limit: 1,
            success: (v) {
              if (v.isNotEmpty) {
                _handleImageChange(v[0]);
                _focusNode.requestFocus();
              }
            },
          ),
          10.horizontalSpace,
          Text(
            widget.hintText,
            style: TextStyle(
              color: COLOR.color_8e8e93,
              fontSize: 13.w,
            ),
          ),
        ],
      ),
    ).onOpaqueTap(() {
      setState(() {
        _showInput = true;
      });
      _focusNode.requestFocus();
    });
  }

  Widget _buildExpandedInput() {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: COLOR.white_10,
        borderRadius: BorderRadius.circular(15.w),
      ),
      padding: EdgeInsets.all(10.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  focusNode: _focusNode,
                  maxLines: 5,
                  minLines: 1,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 13.w,
                  ),
                  controller: _textController,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    contentPadding: EdgeInsets.zero,
                    hintStyle: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 13.w,
                    ),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0)),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0)),
                    ),
                  ),
                  onSubmitted: (_) => _handleSend(),
                ),
                (_image != null && _image!.isNotEmpty)
                    ? Stack(
                        children: <Widget>[
                          ImageView(
                            src: _image!,
                            width: 50.w,
                            height: 50.w,
                            borderRadius: BorderRadius.circular(5.w),
                          ),
                          Positioned(
                            top: 2.w,
                            right: 2.w,
                            child: Image.asset(
                              AppImagePath.community_add_delete,
                              width: 13.w,
                              height: 13.w,
                            ).onOpaqueTap(() {
                              _handleImageChange(null);
                            }),
                          ),
                        ],
                      ).paddingTop(5.w)
                    : ImageComm(
                        limit: 1,
                        success: (v) {
                          if (v.isNotEmpty) {
                            _handleImageChange(v[0]);
                            _focusNode.requestFocus();
                          }
                        },
                      ),
              ],
            ),
          ),
          ImageView(
            src: AppImagePath.community_comment_send,
            width: 16.w,
            height: 16.w,
            fit: BoxFit.cover,
          ).paddingOnly(left: 5.w, top: 5.w).onOpaqueTap(_handleSend),
        ],
      ),
    );
  }
}
