import 'package:flutter/material.dart';

/// 安全区域封装
class CommonScaffold extends StatelessWidget {
  Widget body;
  Widget? bottomNavigationBar;
  bool? resizeToAvoidBottomInset;
  Color? backgroundColor;
  bool safeArea;

  CommonScaffold({
    super.key,
    required this.body,
    this.resizeToAvoidBottomInset = false,
    this.backgroundColor,
    this.bottomNavigationBar,
    this.safeArea = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: safeArea ? SafeArea(child: body) : body,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: backgroundColor,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
