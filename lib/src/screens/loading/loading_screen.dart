import 'dart:async';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/screens/ideposit/ideposit_screen.dart';
import 'package:msvn/src/utils/app_state_notifier.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/ideposit/widget/buildDialogFilter.dart';
import 'package:provider/provider.dart';
import 'package:shared/modules/deposit_type/model/deposit_type_model.dart';
import 'package:shared/modules/language/bloc/language/language_event.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_event.dart';
import 'package:shared/globals.dart' as globals;
import 'package:shared/modules/theme/bloc/bloc_controller.dart';
import 'package:shared/modules/theme/bloc/theme/theme_event.dart';

class LoadingScreen extends StatefulWidget {
  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  late MethodChannel _channel;
  late LanguageBloc languageBloc;
  late ThemeBloc themeBloc;
  String screen = "";
  void checkDevice() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    IosDeviceInfo info = await deviceInfo.iosInfo;
    if (info.name!.toLowerCase().contains("ipad")) {
      setState(() {
        globals.isIpad = true;
      });
    } else {
      setState(() {
        globals.isIpad = false;
      });
    }
  }

  void getAccount(String langId, String session, String accountNo,
      String customerId, String otpType, String linkURL, int nightMod) async {
    setState(() {
      globals.addToBuy = false;
      globals.autoRenewIDeposit = false;
      globals.depositTypeModel = DepositTypeModel();
      globals.accountNo = accountNo;
      globals.sessionID = session;
      globals.customerId = customerId;
      globals.langId = langId;
      globals.linkURL = linkURL;
      globals.otpType = otpType;
      globals.statusIDeposit = -2;
      globals.indexDateIDeposit = -1;
      globals.sendMoney = "";
      globals.nightMod = nightMod;
      globals.fromDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 365);
      globals.toDate = DateTime.now();
      globals.fromDateNormalOrder = DateTime(
          DateTime.now().year, DateTime.now().month - 3, DateTime.now().day);
      globals.toDate = DateTime.now();
    });
  }

  @override
  void initState() {
    super.initState();
    checkDevice();
    _channel = const MethodChannel('multiple-flutters');
    languageBloc = LanguageBlocController().languageBloc;
    _channel.setMethodCallHandler((call) async {
      if (call.method == "getAccount") {
        print("---------------${call.arguments.toString()}");
        var data = call.arguments.toString().split(",");
        print("printdata\n${data}");
        getAccount(
          data[0].toString().trim(),
          data[1].toString().trim(),
          data[2].toString().trim(),
          data[3].toString().trim(),
          data[4].toString().trim(),
          data[5].toString().trim(),
          int.parse(data[6].toString().trim()),
        );
        print("Langid is: ${globals.langId}");

        // if (globals.langId.toString().trim() == "1") {
        //   print("Tien Vietssss");
        //   languageBloc.add(ChangeLanguage(language: "VI"));

        //   context.setLocale(Locale('vi'));
        // } else {
        //   print("Tien Anhssss");
        //   languageBloc.add(ChangeLanguage(language: "EN"));
        //   // context.resetLocale();
        //   context.setLocale(Locale('en'));
        // }
        //CHANGE LINGHT/DARK MODE
        setState(() {
          isDarkMode = globals.nightMod == 1 ? false : true;
        });
        themeBloc = ThemeBlocController().themeBloc;
        Provider.of<AppStateNotifier>(context, listen: false)
            .updateTheme(isDarkMode);
        themeBloc.add(ChangeTheme(isDark: isDarkMode));
        print(data);
        print("loacale ${context.locale}");
      } else if (call.method == "screen") {
        setState(() {
          globals.screen = call.arguments;
        });
      } else {
        throw Exception('not implemented ${call.method}');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Timer(Duration(milliseconds: 500), () {
      /*Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BondOrder(),
        ),
      );*/
    });
    return Scaffold(
      body: LoadIcon(),
    );
  }
}
