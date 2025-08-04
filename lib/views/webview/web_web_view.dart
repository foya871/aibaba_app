/*
 * @Author: wdz
 * @Date: 2025-04-26 14:45:45
 * @LastEditTime: 2025-07-17 12:25:38
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /aibaba_app/lib/views/webview/web_web_view.dart
 */
import 'package:flutter/material.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class H5WebViewPage extends StatefulWidget {
  final String url;
  const H5WebViewPage({
    super.key,
    required this.url,
  });
  @override
  State<H5WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<H5WebViewPage> {
  late WebViewXController _controller;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: WebViewX(
        initialSourceType: SourceType.url,
        width: screenWidth,
        height: screenHeight,
        initialContent: widget.url,
        webSpecificParams: const WebSpecificParams(
          additionalSandboxOptions: [
            'allow-downloads',
            'allow-forms',
            'allow-modals',
            'allow-orientation-lock',
            'allow-pointer-lock',
            'allow-popups',
            'allow-popups-to-escape-sandbox',
            'allow-presentation',
            // 'allow-same-origin',
            // 'allow-top-navigation',
            // 'allow-top-navigation-by-user-activation',
          ],
        ),
        javascriptMode: JavascriptMode.unrestricted,
        onWebViewCreated: (controller) {
          _controller = controller;
        },
      ),
    );
  }
}
