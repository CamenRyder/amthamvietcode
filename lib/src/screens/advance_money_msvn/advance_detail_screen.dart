import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/advance_money_msvn/advance_money_provider.dart';
import 'package:msvn/src/screens/advance_money_msvn/model/advance_history_model.dart';
import 'package:msvn/src/widgets/constants.dart';

import 'package:shared/globals.dart' as globals;

class AdvanceDetailScreen extends StatefulWidget {
  AdvanceHistoryModel advanceHistoryModel;
  bool isIpad;
  Function()? onTap;
  AdvanceDetailScreen(
      {super.key,
      required this.advanceHistoryModel,
      required this.isIpad,
      required this.onTap});

  @override
  State<AdvanceDetailScreen> createState() => _AdvanceDetailScreenState();
}

class _AdvanceDetailScreenState extends State<AdvanceDetailScreen> {
  @override
  Widget build(BuildContext context) {
    DateTime advanceDate =
        convertStringtoDateTime(widget.advanceHistoryModel.advanceDate)!;
    DateTime dueDate =
        convertStringtoDateTime(widget.advanceHistoryModel.dueDate)!;
    return MediaQuery(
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
                widget.isIpad
                    ? SizedBox()
                    : SizedBox(
                        height: 40,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 4, right: 3),
                          child: GestureDetector(
                            onTap: (() {
                              Navigator.pop(context);
                              // SystemNavigator.pop();
                            }),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.arrow_back_ios,
                                  size: appBarSize,
                                  color: ColorConstants().mainColor,
                                ),
                                Text(
                                  LocaleKeys.History.tr(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      color: ColorConstants().mainColor,
                                      fontSize: appBarSize),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                Center(
                  child: Text(
                    LocaleKeys.transaction_details.tr(),
                    style: GlobalStyles2.boldStyle.copyWith(
                        color: Theme.of(context).primaryColorDark,
                        fontSize: appBarSize,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ),
        body: CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate([
                Container(
                  height: 120,
                  margin: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Theme.of(context).shadowColor.withOpacity(0.4),
                  ),
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.advanceHistoryModel.price > 0
                              ? "+" +
                                  widget.advanceHistoryModel.price
                                      .convertNumberUS()
                              : widget.advanceHistoryModel.price
                                  .convertNumberUS(),
                          style: GlobalStyles2.normalStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 30,
                              fontWeight: FontWeight.w600),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          widget.advanceHistoryModel.text,
                          style: GlobalStyles2.normalStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: textSize,
                              fontWeight: FontWeight.normal),
                        ),
                      ]),
                ),
                Container(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            LocaleKeys.status.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().grey6MBKE,
                                fontSize: textSize,
                                fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            LocaleKeys.number_of_days.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().grey6MBKE,
                                fontSize: textSize,
                                fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            LocaleKeys.Fee_.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().grey6MBKE,
                                fontSize: textSize,
                                fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            LocaleKeys.net_amount_received.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().grey6MBKE,
                                fontSize: textSize,
                                fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            LocaleKeys.request_date.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().grey6MBKE,
                                fontSize: textSize,
                                fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            getStatusUtilities(
                                widget.advanceHistoryModel.status),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().green1MBKE,
                                fontSize: textSize,
                                fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            dueDate.difference(advanceDate).inDays.toString(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: textSize,
                                fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            widget.advanceHistoryModel.advanceFEE
                                .convertNumberUS(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: textSize,
                                fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            widget.advanceHistoryModel.nETAdvance
                                .convertNumberUS(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: textSize,
                                fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            convertDateDateTime(advanceDate),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: textSize,
                                fontWeight: FontWeight.normal),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.fromLTRB(15, 55, 15, 0),
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: ColorConstants().mainColor),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                              builder: (context) => AdvancedMoneyProvider(
                                    isIpad: widget.isIpad,
                                    selectTab: 0,
                                    accountNo: globals.accountNo,
                                  )),
                          (route) => false);

                      // Navigator.pop(context);
                    },
                    child: Center(
                      child: Text(
                        LocaleKeys.create_new_transaction.tr(),
                        style: GlobalStyles.normalStyle.copyWith(
                          fontSize: appBarSize,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
