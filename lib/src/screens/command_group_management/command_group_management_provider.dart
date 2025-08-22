import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/command_group_management/command_group_management_screen.dart';
import 'package:shared/globals.dart' as globals;
import 'package:shared/modules/language/bloc/language/language_bloc_public.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';

List<String> listStatusAdvance = [
  LocaleKeys.all.tr(), //""
  LocaleKeys.Buy.tr(), //"B"
  LocaleKeys.Sell.tr(), //S
  LocaleKeys.Sell_pledge.tr(), //3
  LocaleKeys.cancel_buy.tr(), //4
  LocaleKeys.cancel_sale.tr(), //5
  LocaleKeys.edit_buy.tr(), //6
  LocaleKeys.edit_sell.tr() //7
];

int getStringSide(String side) {
  switch (side) {
    case "":
      return 0;
    case "B":
      return 1;
    case "S":
      return 2;
    case "3":
      return 3;
    case "4":
      return 4;
    case "5":
      return 5;
    case "6":
      return 6;
    case "7":
      return 7;
    default:
      return 0;
  }
}

class CommandGroupManagementProvider extends StatefulWidget {
  const CommandGroupManagementProvider({super.key});

  @override
  State<CommandGroupManagementProvider> createState() =>
      _CommandGroupManagementProviderState();
}

class _CommandGroupManagementProviderState
    extends State<CommandGroupManagementProvider>
    with TickerProviderStateMixin {
  late TabController tabController;
  late LanguageBloc languageBloc;
  late MethodChannel _channel;
  late CGMOperationScreenBloc cgmOperationScreenBloc;
  SubAccountBloc subAccountBloc = SubAccountBloc();

  List<int> listCheck = [];
  List<String> listStock = [];
  bool editting = false;
  void getAccount(String langId, String session, String accountNo,
      String customerId, String otpType, String linkURL) {
    setState(() {
      globals.accountNo = accountNo;
      globals.sessionID = session;
      globals.customerId = customerId;
      globals.langId = langId;
      globals.linkURL = linkURL;
      globals.otpType = otpType;
      globals.statusIDeposit = -2;
      globals.indexDateIDeposit = -1;
      globals.sendMoney = "";
      globals.fromDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 365);
      globals.toDate = DateTime.now();
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    tabController = TabController(initialIndex: 0, length: 3, vsync: this);
    super.initState();
    cgmOperationScreenBloc =
        CGMOperationScreenController().cgmOperationScreenBloc;

    _channel = const MethodChannel('multiple-flutters');
    _channel = const MethodChannel('multiple-flutters');

    languageBloc = LanguageBlocController().languageBloc;
    subAccountBloc.add(GetListSubAccount());
    // cgmOperationScreenBloc.add(CGMOperationScreenEventGetStockList(listName: ""));
    _channel.setMethodCallHandler((call) async {
      if (call.method == "getAccount") {
        var data = call.arguments.toString().split(",");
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
              data[5].toString().trim());
        }
        print("Langid is: ${globals.langId}");
        // context.resetLocale();
        // context.deleteSaveLocale();
        if (globals.langId.toString().trim() == "1") {
          print("Tien Vietssss");
          languageBloc.add(ChangeLanguage(language: "VI"));

          context.setLocale(Locale('vi'));
        } else {
          print("Tien Anhssss");
          languageBloc.add(ChangeLanguage(language: "EN"));
          // context.resetLocale();
          context.setLocale(Locale('en'));
        }

        subAccountBloc.add(GetListSubAccount());
        print(data);
        print("loacale ${context.locale}");
      } else {
        throw Exception('not implemented ${call.method}');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CGMOperationScreenBloc, CGMOperationScreenState>(
      bloc: cgmOperationScreenBloc,
      listener: (BuildContext context, CGMOperationScreenState state) {
        print("CGMOperationScreenState: " + state.toString());
        // if (state is CGMOperationScreenGetListCheckDone) {
        //   setState(() {
        //     listCheck = state.listCheck;
        //     editting = state.editting;
        //     print("listCheck: " + listCheck.length.toString());
        //   });
        // }
        // if (state is CGMOperationScreenGetStockListDone) {
        //   setState(() {
        //     listStock = [];

        //     for (int i = 0; i < state.listStock.length; i++) {
        //       if (state.listStock[i].length == 3) {
        //         listStock.add(state.listStock[i]);
        //       }
        //     }
        //   });
        //   cgmOperationScreenBloc.emit(CGMOperationScreenInitial());
        // }
      },
      child: CommandGroupManagementScreen(
        cgmOperationScreenBloc: cgmOperationScreenBloc,
        isIpad: false,
        tabController: tabController,
        channel: _channel,
        subAccountBloc: subAccountBloc,
        editting: editting,
        listCheck: listCheck,
        listStock: listStock,
      ),
    );
  }
}
