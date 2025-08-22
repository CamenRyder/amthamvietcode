import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:msvn/src/utils/my_http_overrides.dart';

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  InAppLocalhostServer localhostServer = new InAppLocalhostServer();
  await localhostServer.start();
  HttpOverrides.global = MyHttpOverrides();
  Future.delayed(const Duration(seconds: 5)).then((val) {
    // Your logic here 
    runApp(MyApp());
  });
  }

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: InAppWebViewExample());
  }
}

class InAppWebViewExample extends StatefulWidget {
  @override
  _InAppWebViewExampleState createState() => _InAppWebViewExampleState();
}

class _InAppWebViewExampleState extends State<InAppWebViewExample> {
  late InAppWebViewController _webViewController;

  @override
  Widget build(BuildContext context) {
    //https://support.apple.com/en-vn/102229
    //http://localhost:8080/assets/index.html?symbol=HPG&theme=dark
    return Scaffold(
      appBar: AppBar(title: Text("InAppWebView Example")),
      body: InAppWebView(
        /*initialOptions: InAppWebViewGroupOptions(
          crossPlatform:  InAppWebViewOptions(
            minimumFontSize: 25,
            cacheEnabled: false,
            javaScriptEnabled: true,
            transparentBackground: true,
            verticalScrollBarEnabled: true,
            allowFileAccessFromFileURLs: true,
            allowUniversalAccessFromFileURLs: true,
            clearCache: true
          ),
        ),*/
        initialSettings: InAppWebViewSettings(
          minimumFontSize: 25,
            cacheEnabled: false,
            javaScriptEnabled: true,
            transparentBackground: true,
            verticalScrollBarEnabled: true,
            allowFileAccessFromFileURLs: true,
            allowUniversalAccessFromFileURLs: true,
            //clearCache: true,
            allowFileAccess: true,
            allowContentAccess: true,
            useShouldInterceptRequest: true,
            clearSessionCache: true,
            safeBrowsingEnabled: false,
        ),
        initialUrlRequest: URLRequest(url: WebUri("http://localhost:8080/assets/index.html?symbol=ACB&theme=dark")),
        onWebViewCreated: (InAppWebViewController controller) {
          _webViewController = controller;
        },
      ),
    );
  }
}
