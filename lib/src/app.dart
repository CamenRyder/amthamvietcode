import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:msvn/main.dart';
import 'config/theme_data.dart';
import 'routes/index.dart';
import 'utils/app_state_notifier.dart';

String selectAccout = "";
String selectBankAccout = "";
int itemBankAccount = 0;
int selectPartTime = 0;
File? avatar;
var nf = NumberFormat.currency(locale: 'eu', symbol: "", decimalDigits: 0);
var nfDouble =
    NumberFormat.currency(locale: 'eu', decimalDigits: 2, symbol: "");

class App extends StatefulWidget {
  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  void checkDevice() async {
    // DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    // IosDeviceInfo info = await deviceInfo.iosInfo;
    // if (info.name!.toLowerCase().contains("ipad")) {
    //   setState(() {
    //     globals.isIpad = true;
    //   });
    // } else {
    //   setState(() {
    //     globals.isIpad = false;
    //   });
    // }
  }

  @override
  void initState() {
    super.initState();
    // checkDevice();
  }

  Widget build(BuildContext context) {
    return Consumer<AppStateNotifier>(builder: (context, appState, child) {
      return MaterialApp(
        // translationsKeys: AppTranslation.translations,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        debugShowCheckedModeBanner: kReleaseMode ? false : true,
        // debugShowCheckedModeBanner: false,
        title: 'News!',
        theme: ThemeConfig.darkTheme,
        darkTheme: ThemeConfig.darkTheme,
        themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
        onGenerateRoute: routes,
      );
    });
  }
}
