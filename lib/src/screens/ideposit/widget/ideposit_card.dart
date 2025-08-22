import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/ideposit/taps/detail_history.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:shared/modules/ideposit/model/ideposit_history_model.dart';
import 'package:shared/modules/ideposit/model/ideposit_model.dart';

class iDepositCard extends StatelessWidget {
  iDepositCard({
    Key? key,
    required this.item,
    required this.width,
    required this.height,
    this.showReport = false,
  }) : super(key: key);
  bool showReport;
  final IDepositModel item;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 18),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      width: width,
      // height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).shadowColor,
        border: Border.all(
          width: 0.5,
          color: ColorConstants().grey12MBKE,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "***${item.transactionNo.toString().substring(4, item.transactionNo!.length)}",
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize - 1,
                    color: Theme.of(context).primaryColorDark,
                    fontWeight: FontWeight.w500),
              ),
              Text(
                item.idepositType.toString(),
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize - 1,
                    color: Theme.of(context).primaryColorDark,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.Balance.tr(),
                  style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize,
                    color: Theme.of(context).hintColor,
                  ),
                ),
                Text(
                  processNumber(item.originalAmount.toString()),
                  style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize,
                    color: Theme.of(context).primaryColorDark,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                LocaleKeys.ExpiredDate.tr(),
                style: GlobalStyles2.normalStyle.copyWith(
                  fontSize: textSize,
                  color: Theme.of(context).hintColor,
                ),
              ),
              Text(
                convertDate(item.toDate.toString()),
                style: GlobalStyles2.normalStyle.copyWith(
                  fontSize: textSize,
                  color: Theme.of(context).primaryColorDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class iDepositCardHistory extends StatelessWidget {
  iDepositCardHistory({
    Key? key,
    required this.item,
    required this.width,
    required this.height,
    this.showReport = false,
  }) : super(key: key);
  bool showReport;
  final IDepositHistoryModel item;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => DetailIDepositHistory(
              iDeposit: item,
            ),
            transitionDuration: Duration(milliseconds: 500),
            transitionsBuilder: (_, a, __, c) => FadeTransition(
                alwaysIncludeSemantics: true, opacity: a, child: c),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.symmetric(horizontal: 13, vertical: 11),
        width: width,
        // height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Theme.of(context).shadowColor,
          border: Border.all(
            width: 0.5,
            color: ColorConstants().grey12MBKE,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "***${item.contractID.toString().substring(4, item.contractID!.length)}",
                  style: GlobalStyles2.boldStyle.copyWith(
                    fontSize: textSize - 1,
                    color: Theme.of(context).primaryColorDark,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  item.idepositType.toString(),
                  style: GlobalStyles2.boldStyle.copyWith(
                    fontSize: textSize - 1,
                    color: Theme.of(context).primaryColorDark,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.Balance.tr(),
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: textSize,
                      color: Theme.of(context).hintColor,
                    ),
                  ),
                  Text(
                    processNumber(item.originalAmount.toString()),
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: textSize,
                      color: Theme.of(context).primaryColorDark,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.ExpiredDate.tr(),
                  style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize,
                    color: Theme.of(context).hintColor,
                  ),
                ),
                Text(
                  convertDate(item.toDate.toString()),
                  style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize,
                    color: Theme.of(context).primaryColorDark,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
