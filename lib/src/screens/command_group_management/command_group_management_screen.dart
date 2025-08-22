import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/order_confirmation/order_confirmation_provider.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';
// import 'package:shared/modules/command_group_management/model/item_group_deal.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';
import 'package:shared/globals.dart' as globals;
import '../../enums/stock_order_type.dart';
import 'tab/management_tab.dart';
import 'tab/order_book_tab.dart';
import 'tab/set_command_tab.dart';
import 'widget/custom_swicth.dart';

class CommandGroupManagementScreen extends StatefulWidget {
  bool isIpad;
  TabController tabController;
  SubAccountBloc subAccountBloc;
  CGMOperationScreenBloc cgmOperationScreenBloc;
  MethodChannel channel;
  bool editting;
  List<int> listCheck;
  List<String> listStock;
  CommandGroupManagementScreen({
    super.key,
    required this.isIpad,
    required this.tabController,
    required this.subAccountBloc,
    required this.cgmOperationScreenBloc,
    required this.channel,
    required this.editting,
    required this.listCheck,
    required this.listStock,
  });

  @override
  State<CommandGroupManagementScreen> createState() =>
      _CommandGroupManagementScreenState();
}

class _CommandGroupManagementScreenState
    extends State<CommandGroupManagementScreen> {
  bool editing = false;
  StockOrderType stockOrderType = StockOrderType.BUY;

  @override
  void initState() {
    // TODO: implement initState
    widget.tabController.addListener(() {
      switch (widget.tabController.index) {
        case 0:
          setState(() {
            editing = false;
          });
          widget.cgmOperationScreenBloc.emit(CGMOperationScreenInitial());
          // widget.cgmOperationScreenBloc
          //     .emit(CGMOperationScreenGetListCheckDone([], false));
          break;
        case 1:
          setState(() {
            editing = false;
          });
          if (widget.editting == false) {
            widget.cgmOperationScreenBloc.emit(CGMOperationScreenInitial());
            // widget.cgmOperationScreenBloc
            //     .emit(CGMOperationScreenGetListCheckDone([], false));
          }
          break;
        case 2:
          setState(() {
            editing = false;
          });
          widget.cgmOperationScreenBloc.emit(CGMOperationScreenInitial());
          // widget.cgmOperationScreenBloc
          //     .emit(CGMOperationScreenGetListCheckDone([], false));
          break;
        default:
          setState(() {
            editing = false;
          });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context);
        // print("backkkkkkkkkk");
        // bool isIOS = Theme.of(context).platform == TargetPlatform.iOS;

        // if (isIOS) {
        //   widget.channel.invokeMethod<void>(
        //     "turnBack",
        //   );
        // } else {
        //   // widget.orderConfirmBloc.close();
        //   // Navigator.pushAndRemoveUntil(
        //   //     context,
        //   //     MaterialPageRoute(
        //   //         builder: (context) => OrderConfirmationProvider(
        //   //               isIpad: widget.isIpad,
        //   //             )),
        //   //     (route) => true);
        //   setState(() {
        //     widget.tabController.index = 0;
        //   });

        //   SystemChannels.platform.invokeMethod('SystemNavigator.pop');
        //   // SystemNavigator.pop();
        // }
        return true;
      },
      child: DefaultTabController(
        initialIndex: 0,
        length: 3,
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: Scaffold(
              appBar: AppBar(
                elevation: 0,
                shadowColor: Colors.transparent,
                automaticallyImplyLeading: false,
                title: Container(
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
                  child: Stack(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          widget.isIpad
                              ? SizedBox()
                              : Padding(
                                  padding:
                                      const EdgeInsets.only(left: 4, right: 3),
                                  child: GestureDetector(
                                    onTap: (() {
                                      print("backkkkkkkkkk");
                                      bool isIOS = Theme.of(context).platform ==
                                          TargetPlatform.iOS;

                                      if (isIOS) {
                                        widget.channel.invokeMethod<void>(
                                          "turnBack",
                                        );
                                      } else {
                                        // setState(() {
                                        //   widget.tabController.index = 0;
                                        // });
                                        Navigator.pushAndRemoveUntil(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    OrderConfirmationProvider(
                                                      isIpad: widget.isIpad,
                                                    )),
                                            (route) => false);
                                        // widget.orderConfirmBloc.close();
                                        // Navigator.pushAndRemoveUntil(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //         builder: (context) =>
                                        //             OrderConfirmationProvider(
                                        //               isIpad: widget.isIpad,
                                        //             )),
                                        //     (route) => true);
                                        SystemChannels.platform.invokeMethod(
                                            'SystemNavigator.pop');
                                        // SystemNavigator.pop();
                                      }
                                    }),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.arrow_back_ios,
                                          size: appBarSize,
                                          color: ColorConstants().blue1MBKE,
                                        ),
                                        Text(
                                          LocaleKeys.Extend.tr(),
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .blue1MBKE,
                                                  fontSize: appBarSize),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                          Text(
                            LocaleKeys.command_group.tr(),
                            style: GlobalStyles2.boldStyle.copyWith(
                                color: Theme.of(context).primaryColorDark,
                                fontSize: appBarSize,
                                fontWeight: FontWeight.w700),
                          ),
                          widget.tabController.index == 1
                              ? CustomSwicth(
                                  stockOrderType: stockOrderType,
                                  onTap: (_stockOrderType) {
                                    stockOrderType = _stockOrderType;
                                    print(stockOrderType.toString());
                                  },
                                )
                              : showSelectSubAccount(),
                        ],
                      ),
                    ],
                  ),
                ),
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(40),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: TabBar(
                      onTap: (value) {
                        widget.tabController.animateTo(value);
                      },
                      physics: NeverScrollableScrollPhysics(),
                      controller: widget.tabController,
                      indicatorColor: ColorConstants().blue1MBKE,
                      indicatorSize: TabBarIndicatorSize.label,
                      labelPadding: EdgeInsets.all(0),
                      labelStyle: GlobalStyles2.boldStyle.copyWith(
                        fontSize: titleSize,
                      ),
                      indicator: UnderlineTabIndicator(
                        borderSide: BorderSide(
                          width: 3.0,
                          color: ColorConstants().blue1MBKE,
                        ),
                        insets: EdgeInsets.symmetric(vertical: 5),
                      ),
                      labelColor: ColorConstants().blue1MBKE,
                      unselectedLabelColor: ColorConstants.grey6MBKED,
                      tabs: <Widget>[
                        Tab(
                          iconMargin: EdgeInsets.all(0),
                          text: " " + LocaleKeys.Manegement.tr() + " ",
                        ),
                        Tab(
                          iconMargin: EdgeInsets.all(0),
                          text: " " + LocaleKeys.placeOrder.tr() + " ",
                        ),
                        Tab(
                          iconMargin: EdgeInsets.all(0),
                          text: " " + LocaleKeys.orderBook.tr() + " ",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              body: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: TabBarView(
                  controller: widget.tabController,
                  // physics: NeverScrollableScrollPhysics(),
                  children: [
                    Container(
                        //     child: ManagementTab(
                        //   tabController: widget.tabController,
                        //   listCheck: widget.listCheck,
                        //   cgmOperationScreenBloc: widget.cgmOperationScreenBloc,
                        // )
                        ),
                    Container(
                        child: OrderBookTab(
                      channel: widget.channel,
                      subAccountBloc: widget.subAccountBloc,
                      listCheck: widget.listCheck,
                      listStock: widget.listStock,
                      cgmOperationScreenBloc: widget.cgmOperationScreenBloc,
                    )),
                    Container(
                        child: SetCommandTab(
                      editing: editing,
                      channel: widget.channel,
                      subAccountBloc: widget.subAccountBloc,
                    ))
                  ],
                ),
              )),
        ),
      ),
    );
  }

  List<String> listsubAccount = [];
  Widget showSelectSubAccount() {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Container(
        child: BlocBuilder<SubAccountBloc, SubAccountState>(
          bloc: widget.subAccountBloc,
          builder: (context, state) {
            if (state is SubAccount) {
              listsubAccount = state.subAccount;
              return PullDownButton(
                onCanceled: () {},
                itemBuilder: (context) => [
                  for (int i = 0; i < listsubAccount.length; i++)
                    BuildPullDownMenuItem(
                      showBorder: i < listsubAccount.length - 1 ? true : false,
                      selected:
                          listsubAccount[i].trim() == globals.accountNo.trim()
                              ? true
                              : false,
                      onTap: () async {
                        print("object");
                        widget.channel.invokeMethod<void>(
                            "changeAccount", listsubAccount[i]);
                        // _tabController.index = _tabController.index;
                        setState(() {
                          print("listsubAccount: " + listsubAccount[i].trim());
                          accountNo = listsubAccount[i].trim();
                          print("accountNo: " + accountNo);
                        });

                        // depositTypeBloc = DepositTypeBloc()
                        // ..add(LoadDepositType());

                        // idepositHistoryBloc = IDepositBloc()
                        //   ..add(GetListIDepositContractHistory(
                        //       beginDate: convertDateTimetoString(fromDate),
                        //       endDate: convertDateTimetoString(toDate),
                        //       min: min,
                        //       max: max,
                        //       status: -1));
                        // idepositBloc..add(GetIDeposit());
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
                            fontSize: textSize,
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
      ),
    );
  }
}
