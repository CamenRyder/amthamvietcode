import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/screens/ideposit/widget/report.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:shared/modules/ideposit/model/ideposit_history_model.dart';

class DetailIDepositHistory extends StatefulWidget {
  DetailIDepositHistory({
    Key? key,
    required this.iDeposit,
  }) : super(key: key);
  final IDepositHistoryModel iDeposit;
  @override
  State<DetailIDepositHistory> createState() => _DetailIDepositHistoryState();
}

bool addToBuyingPower = false;
bool autoRenew = false;
String transactionId = "";

class _DetailIDepositHistoryState extends State<DetailIDepositHistory> {
  late IDepositBloc idepositBloc;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    idepositBloc = IDepositBloc()
      ..add(GetIDepositContractActivities(
          contractID: widget.iDeposit.contractID!));
    setState(() {
      addToBuyingPower = widget.iDeposit.addToBuyingPower!;
      autoRenew = widget.iDeposit.autoRenew!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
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
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: (() => Navigator.pop(context)),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.arrow_back_ios,
                                  size: appBarSize,
                                  color: ColorConstants().blue1MBKE,
                                ),
                                Text(
                                  LocaleKeys.History.tr(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    color: ColorConstants().blue1MBKE,
                                    fontSize: appBarSize,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        LocaleKeys.iDeposit_detail.tr(),
                        style: GlobalStyles2.boldStyle.copyWith(
                            color: Theme.of(context).primaryColorDark,
                            fontSize: appBarSize,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
              elevation: 10.0,
              automaticallyImplyLeading: false,
              expandedHeight: 50,
              floating: true,
              snap: true,
            )
          ];
        },
        body: Container(
          child: Stack(
            children: <Widget>[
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
                padding: EdgeInsets.symmetric(
                  vertical: 30,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            padding: EdgeInsets.symmetric(vertical: 30),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Theme.of(context).shadowColor,
                              border: Border.all(
                                width: 1,
                                color: ColorConstants().grey12MBKE,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  LocaleKeys.Balance.tr(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    fontSize: textSize,
                                    color: Theme.of(context).hintColor,
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  processNumber(widget.iDeposit.originalAmount
                                      .toString()),
                                  style: GlobalStyles2.boldStyle.copyWith(
                                    fontSize: appBarSize + 10,
                                    color: Theme.of(context).primaryColorDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 20, left: 25, right: 25),
                            child: Column(
                              children: [
                                BuildRow(
                                  fontWeight: FontWeight.w300,
                                  title: LocaleKeys.Profit.tr(),
                                  text:
                                      "${widget.iDeposit.interestRate}%/${LocaleKeys.year.tr()}",
                                  colorText: Theme.of(context).primaryColorDark,
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  child: BuildRow(
                                    fontWeight: FontWeight.w300,
                                    title: LocaleKeys.Period.tr(),
                                    text:
                                        "${widget.iDeposit.term.toString()} ${LocaleKeys.days.tr()}",
                                    colorText:
                                        Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                BuildRow(
                                  fontWeight: FontWeight.w300,
                                  title: LocaleKeys.Interest_received.tr(),
                                  text: processNumber(widget
                                      .iDeposit.interestValuePaid
                                      .toString()),
                                  colorText: Theme.of(context).primaryColorDark,
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  child: BuildRow(
                                    fontWeight: FontWeight.w300,
                                    title: LocaleKeys.ExpectedTax.tr(),
                                    text: processNumber(widget
                                        .iDeposit.vatAmount
                                        .roundToDouble()
                                        .toString()),
                                    colorText:
                                        Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                BuildRow(
                                  fontWeight: FontWeight.w300,
                                  title: LocaleKeys.Total_amount_withdrawn.tr(),
                                  text: processNumber(
                                      widget.iDeposit.paidAmount.toString()),
                                  colorText: Theme.of(context).primaryColorDark,
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  child: BuildRow(
                                    fontWeight: FontWeight.w300,
                                    title: LocaleKeys.Amount_balance.tr(),
                                    text: processNumber(
                                        widget.iDeposit.balance.toString()),
                                    colorText:
                                        Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                BuildRow(
                                  fontWeight: FontWeight.w300,
                                  title: LocaleKeys.SendDate.tr(),
                                  text: convertDate(
                                      widget.iDeposit.openDate.toString()),
                                  colorText: Theme.of(context).primaryColorDark,
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  child: BuildRow(
                                    fontWeight: FontWeight.w300,
                                    title: LocaleKeys.ExpiredDate.tr(),
                                    text: convertDate(
                                        widget.iDeposit.toDate.toString()),
                                    colorText:
                                        Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                BuildRow(
                                  fontWeight: FontWeight.w300,
                                  title: LocaleKeys.iDepositType.tr(),
                                  text: widget.iDeposit.idepositType.toString(),
                                  colorText: Theme.of(context).primaryColorDark,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 15, bottom: 18),
                                  child: BuildRow(
                                    fontWeight: FontWeight.w300,
                                    title: LocaleKeys.iDeposit_number.tr(),
                                    text: widget.iDeposit.contractID.toString(),
                                    colorText:
                                        Theme.of(context).primaryColorDark,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          margin: EdgeInsets.only(
                                              top: 12, bottom: 35),
                                          child: Row(
                                            children: [
                                              Text(
                                                "${LocaleKeys.Use_to_buy_securities.tr()}?",
                                                style: GlobalStyles2.normalStyle
                                                    .copyWith(
                                                  fontSize: textSize,
                                                  color: Theme.of(context)
                                                      .primaryColorDark,
                                                ),
                                              ),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    bottom: 8),
                                                child: GestureDetector(
                                                  onTap: () {},
                                                  child: Icon(
                                                    Icons.info_outline,
                                                    size: 10,
                                                    color: Theme.of(context)
                                                        .primaryColorDark,
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              "${LocaleKeys.AutomaticallyRenewed.tr()}?",
                                              style: GlobalStyles2.normalStyle
                                                  .copyWith(
                                                fontSize: textSize,
                                                color: Theme.of(context)
                                                    .primaryColorDark,
                                              ),
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 8),
                                              child: GestureDetector(
                                                onTap: () {},
                                                child: Icon(
                                                  Icons.info_outline,
                                                  size: 10,
                                                  color: Theme.of(context)
                                                      .primaryColorDark,
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 12, bottom: 20),
                                          child: AbsorbPointer(
                                            child: CupertinoSwitch(
                                                activeColor: Color.fromRGBO(
                                                    0, 122, 255, 0.3),
                                                value: addToBuyingPower,
                                                onChanged: (value) {}),
                                          ),
                                        ),
                                        AbsorbPointer(
                                          child: CupertinoSwitch(
                                              activeColor: Color.fromRGBO(
                                                  0, 122, 255, 0.3),
                                              value: autoRenew,
                                              onChanged: (value) {}),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        margin: EdgeInsets.only(top: 30),
                        child: BlocBuilder<IDepositBloc, IDepositState>(
                          bloc: idepositBloc,
                          builder: (context, state) {
                            if (state is IDepositInitial) {
                              return Container();
                            }

                            if (state is IDepositContractActivitie) {
                              if (state.listActivity.length == 0) {
                                return Container();
                              } else {
                                return Report(
                                  data: state.listActivity,
                                );
                              }
                            } else {
                              return Center(
                                child: Text(LocaleKeys.No_data_to_display.tr()),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
