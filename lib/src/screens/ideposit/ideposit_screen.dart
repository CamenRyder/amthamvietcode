import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/ideposit/taps/history_tap.dart';
import 'package:msvn/src/screens/ideposit/taps/management_tap.dart';
import 'package:msvn/src/screens/ideposit/taps/send_money_tap.dart';
import 'package:msvn/src/screens/ideposit/widget/buildDialogFilter.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/screens/ideposit/widget/rule_ideposit.dart';
import 'package:msvn/src/screens/ideposit/widget/success_card.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/deposit_type/model/deposit_type_model.dart';
import 'package:shared/modules/language/bloc/language/language_event.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_event.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_state.dart';
import 'package:shared/globals.dart' as globals;

class IdepositScreen extends StatefulWidget {
  @override
  State<IdepositScreen> createState() => _IdepositScreenState();
  int initialIndex;
  bool isIpad;
  IdepositScreen({
    required this.isIpad,
    this.initialIndex = 0,
  });
}

class _IdepositScreenState extends State<IdepositScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  DepositTypeBloc depositTypeBloc = DepositTypeBloc();
  IDepositBloc idepositBloc = IDepositBloc();
  SubAccountBloc subAccountBloc = SubAccountBloc();
  late MethodChannel _channel;
  IDepositBloc idepositHistoryBloc = IDepositBloc();
  late LanguageBloc languageBloc;
  List<String> listsubAccount = [];
  void getAccount(String langId, String session, String accountNo,
      String customerId, String otpType, String linkURL) async {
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
      globals.selectVarIdeposit = false;
      globals.fromDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 365);
      globals.toDate = DateTime.now();
    });
  }

  @override
  void initState() {
    super.initState();
    _channel = const MethodChannel('multiple-flutters');
    _tabController = TabController(initialIndex: 0, length: 3, vsync: this);
    _tabController.animateTo(0);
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
            data[5].toString().trim());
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

        subAccountBloc = SubAccountBloc()..add(GetListSubAccount());
        idepositHistoryBloc = IDepositBloc()
          ..add(GetListIDepositContractHistory(
              beginDate: DateFormat("yyyyMMdd").format(globals.fromDate),
              endDate: DateFormat("yyyyMMdd").format(globals.toDate),
              min: min,
              max: max,
              status: -1));

        depositTypeBloc = DepositTypeBloc()..add(LoadDepositType());
        idepositBloc = IDepositBloc()..add(GetIDeposit());

        print(data);
        print("loacale ${context.locale}");
      } else {
        throw Exception('not implemented ${call.method}');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      children: [
        SafeArea(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 18),
                width: double.infinity,
                height: 40,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 0.5,
                      color: Theme.of(context).hintColor,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    widget.isIpad
                        ? Container()
                        : Padding(
                            padding: const EdgeInsets.only(left: 4, right: 3),
                            child: GestureDetector(
                              onTap: (() {
                                setState(() {
                                  selectVarIdeposit = false;
                                });
                                // SystemNavigator.pop();
                                _channel.invokeMethod<void>(
                                  "turnBack",
                                );
                              }),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.arrow_back_ios,
                                    size: appBarSize,
                                    color: ColorConstants().blue1MBKE,
                                  ),
                                  Text(
                                    LocaleKeys.Extend.tr(),
                                    style: GlobalStyles2.normalStyle.copyWith(
                                        color: ColorConstants().blue1MBKE,
                                        fontSize: 18),
                                  ),
                                ],
                              ),
                            ),
                          ),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        "iDeposit",
                        style: GlobalStyles2.boldStyle.copyWith(
                            color: Theme.of(context).primaryColorDark,
                            fontSize: 19,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    showSelectSubAccount(),
                  ],
                ),
              ),
              //taps
              PreferredSize(
                preferredSize: Size.fromHeight(40),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TabBar(
                    labelStyle: GlobalStyles2.boldStyle.copyWith(
                      fontSize: titleSize,
                    ),
                    padding: EdgeInsets.only(left: 18),
                    indicatorSize: TabBarIndicatorSize.label,
                    indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(
                        width: 3.0,
                        color: ColorConstants().blue1MBKE,
                      ),
                      insets: EdgeInsets.symmetric(vertical: 5),
                    ),
                    labelColor: ColorConstants().blue1MBKE,
                    unselectedLabelColor: ColorConstants.grey6MBKED,
                    tabs: [
                      Tab(text: "  ${LocaleKeys.Term.tr()}  "),
                      Tab(text: "  ${LocaleKeys.Manegement.tr()}  "),
                      Tab(text: "  ${LocaleKeys.History.tr()}  "),
                    ],
                    // padding: EdgeInsets.only(left: ),
                    indicatorPadding: const EdgeInsets.only(right: 5),
                    labelPadding: const EdgeInsets.only(right: 5),
                    isScrollable: true,
                    controller: _tabController,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            child: Column(
              children: [
                BlocBuilder<IDepositBloc, IDepositState>(
                    bloc: IDepositBloc()..add(GetIDeposit()),
                    builder: (context, state) {
                      Future.microtask(() {
                        if (state is IDepositError) {
                          if (state.retCode == "1" &&
                              state.messageObject != "") {
                            showRegisterCard(context);
                          }
                        }
                      });
                      return Container();
                    }),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      SendMoney(
                        idepositBloc: idepositBloc,
                        depositTypeBloc: depositTypeBloc,
                        tapController: _tabController,
                      ),
                      Management(
                        idepositBloc: idepositBloc,
                        tapController: _tabController,
                      ),
                      HistoryTap(idepositBloc: idepositHistoryBloc),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ));
  }

  Container showSelectSubAccount() {
    return Container(
      child: BlocBuilder<SubAccountBloc, SubAccountState>(
        bloc: subAccountBloc,
        builder: (context, state) {
          if (state is SubAccount) {
            listsubAccount = state.subAccount;
            return PullDownButton(
              onCanceled: () {},
              itemBuilder: (context) => [
                for (int i = 0; i < listsubAccount.length; i++)
                  PullDownMenuItem.selectable(
                    selected: listsubAccount[i].trim() == accountNo.trim()
                        ? true
                        : false,
                    onTap: () async {
                      _channel.invokeMethod<void>(
                          "changeAccount", listsubAccount[i]);
                      _tabController.index = _tabController.index;
                      setState(() {
                        accountNo = listsubAccount[i].trim();
                      });
                      depositTypeBloc = DepositTypeBloc()
                        ..add(LoadDepositType());

                      idepositHistoryBloc = IDepositBloc()
                        ..add(GetListIDepositContractHistory(
                            beginDate: DateFormat("yyyyMMdd").format(fromDate),
                            endDate: DateFormat("yyyyMMdd").format(toDate),
                            min: min,
                            max: max,
                            status: -1));
                      idepositBloc..add(GetIDeposit());
                    },
                    title: listsubAccount[i],
                  ),
              ],
              position: PullDownMenuPosition.automatic,
              buttonBuilder: (context, showMenu) => CupertinoButton(
                onPressed: () {
                  showMenu();
                },
                padding: EdgeInsets.zero,
                child: Container(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        accountNo,
                        style: GlobalStyles2.normalStyle.copyWith(
                          color: ColorConstants().blue1MBKE,
                          fontSize: 17,
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: ColorConstants().blue1MBKE,
                      )
                    ],
                  ),
                ),
              ),
            );
          } else {
            return Container();
          }
        },
      ),
    );
  }

  Future<dynamic> showRegisterCard(BuildContext context) {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return SuccessCard(
            tapController: _tabController,
            nameCard: LocaleKeys.Register_for_iDeposit_transaction.tr(),
            success: false,
            title: "",
            height: 325,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: GestureDetector(
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (context) => RuleIDeposit())),
                child: Text.rich(
                  TextSpan(
                      text: LocaleKeys.Agree_and_confirm_signing.tr(),
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize - 1,
                        color: Theme.of(context).primaryColorDark,
                      ),
                      children: [
                        TextSpan(
                          text:
                              " ${LocaleKeys.iDeposit_deposit_management_trust_contract.tr()}",
                          style: GlobalStyles2.normalStyle.copyWith(
                            color: ColorConstants().blue1MBKE,
                            fontSize: textSize - 1,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ]),
                  textAlign: TextAlign.center,
                  softWrap: true,
                ),
              ),
            ),
          );
        });
  }
}
