import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../main.dart';

class MyTradingView extends StatelessWidget {
  const MyTradingView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TradingView();
  }
}

class TradingView extends StatefulWidget {
  const TradingView({Key? key}) : super(key: key);

  @override
  State<TradingView> createState() => _TradingViewState();
  
}

class _TradingViewState extends State<TradingView> {

  @override
  void initState(){
    super.initState();
    if (localhostServer.isRunning() == false) {
      localhostServer.start();
    }
    SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeRight,
        DeviceOrientation.landscapeLeft,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Trading View Demo"),
      ),
      body: Column(
        children: [
          Expanded(
            child: Text("http://localhost:8080/assets/index.html?symbol=AAPL"),
            
          )
        ],
      ),
    );
  }
  @override
  dispose(){
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp
    ]);
    super.dispose();
  }
}
