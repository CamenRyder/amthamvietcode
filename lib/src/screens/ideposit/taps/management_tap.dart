import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/ideposit/taps/detail_ideposit.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../widget/ideposit_card.dart';

class Management extends StatefulWidget {
  @override
  State<Management> createState() => _ManagementState();
  IDepositBloc idepositBloc;
  TabController tapController;
  Management({required this.idepositBloc, required this.tapController});
}

class _ManagementState extends State<Management> {
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  bool isLoad = false;

  void _onRefresh() async {
    widget.idepositBloc = IDepositBloc()..add(GetIDeposit());
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      if (widget.idepositBloc.state is IDepositInitial) {
      } else {
        timer.cancel();
        _refreshController.refreshCompleted();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    widget.idepositBloc = IDepositBloc()..add(GetIDeposit());
  }

  @override
  Widget build(BuildContext context) {
    final double width = GetSize().getWidth(context) * 0.9;
    final double height = GetSize().getHeight(context) * 0.15;
    return SmartRefresher(
      enablePullDown: true,
      enablePullUp: false,
      controller: _refreshController,
      onRefresh: _onRefresh,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: SvgPicture.asset(
              "assets/images/svg/back_ground_icon1.svg",
              fit: BoxFit.cover,
              color: Theme.of(context).shadowColor,
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: SvgPicture.asset(
              "assets/images/svg/back_ground_icon2.svg",
              color: Theme.of(context).shadowColor,
              width: 100,
              height: 100,
            ),
          ),
          Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: BlocBuilder<IDepositBloc, IDepositState>(
                bloc: widget.idepositBloc,
                builder: (context, state) {
                  if (state is IDepositInitial) {
                    return LoadIcon();
                  }
                  if (state is IDepositLoad) {
                    if (state.data.length != 0) {
                      return Column(
                        children: [
                          Container(
                            padding: EdgeInsets.only(
                                bottom: 20, left: 10, right: 10),
                            child: Column(children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    LocaleKeys.Total_balance.tr(),
                                    style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      fontWeight: FontWeight.w300,
                                      color: ColorConstants().blue1MBKE,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    processNumber(
                                        state.sumOriginalAmount.toString()),
                                    style: GlobalStyles2.boldStyle.copyWith(
                                      fontSize: titleSize + 8,
                                      color: Theme.of(context).primaryColorDark,
                                    ),
                                  ),
                                ],
                              )
                            ]),
                          ),
                          Expanded(
                            child: ListView.builder(
                                itemCount: state.data.length,
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          PageRouteBuilder(
                                            pageBuilder: (_, __, ___) =>
                                                DetailiDeposit(
                                              idepositBloc: IDepositBloc(),
                                              item: state.data[index],
                                            ),
                                            transitionDuration:
                                                Duration(milliseconds: 500),
                                            transitionsBuilder: (_, a, __, c) =>
                                                FadeTransition(
                                                    opacity: a, child: c),
                                          )).then((value) {
                                        if (value == 1) {
                                          setState(() {
                                            widget.tapController.index = 2;
                                          });
                                        } else {
                                          setState(() {
                                            widget.tapController.index = 1;
                                          });
                                        }
                                        widget.idepositBloc
                                          ..add(
                                            GetIDeposit(),
                                          );
                                      });

                                      // Navigator.push(
                                      //   context,
                                      //   MaterialPageRoute(
                                      //     builder: (context) => DetailiDeposit(
                                      //       idepositBloc: IDepositBloc(),
                                      //       item: state.data[index],
                                      //     ),
                                      //   ),
                                      // ).then((value) {
                                      //   if (value == 1) {
                                      //     setState(() {
                                      //       widget.tapController.index = 2;
                                      //     });
                                      //   } else {
                                      //     setState(() {
                                      //       widget.tapController.index = 1;
                                      //     });
                                      //   }
                                      //   widget.idepositBloc
                                      //     ..add(
                                      //       GetIDeposit(),
                                      //     );
                                      // });
                                    },
                                    child: iDepositCard(
                                        item: state.data[index],
                                        width: width,
                                        height: height),
                                  );
                                }),
                          ),
                        ],
                      );
                    } else {
                      return Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              LocaleKeys.No_data_to_display.tr(),
                              style: TextStyle(fontSize: 15),
                            ),
                          ],
                        ),
                      );
                    }
                  } else {
                    if (state is IDepositError) {
                      if (state.retCode == "9") {
                        MethodChannel _channel;
                        _channel = const MethodChannel('multiple-flutters');
                        _channel.invokeMethod<void>("turnBack");
                      }
                    }
                    return Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            LocaleKeys.No_data_to_display.tr(),
                            style: TextStyle(fontSize: 15),
                          ),
                        ],
                      ),
                    );
                  }
                },
              )),
        ],
      ),
    );
  }
}
