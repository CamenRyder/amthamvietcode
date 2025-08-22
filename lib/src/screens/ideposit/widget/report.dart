import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:shared/modules/ideposit/model/ideposit_activity_model.dart';

class Report extends StatelessWidget {
  Report({
    Key? key,
    required this.data,
  }) : super(key: key);
  final List<IDepositActivityModel> data;

  String checkTitle(String action) {
    if (action == "1770") {
      return LocaleKeys.Create_iDeposit.tr();
    }
    if (action == "1733") {
      return LocaleKeys.Renew_iDeposit.tr();
    }
    return LocaleKeys.Withdraw_iDeposit.tr();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset("assets/images/svg/dollar_icon2.svg"),
              const SizedBox(
                width: 5,
              ),
              Text(
                LocaleKeys.iDeposit_statement_details.tr(),
                style: GlobalStyles2.boldStyle.copyWith(
                  color: ColorConstants().blue1MBKE,
                  fontSize: titleSize,
                ),
              )
            ],
          ),
          Column(
            children: [
              for (int i = 0; i < data.length; i++)
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        width: 1,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  child: Column(children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          checkTitle(data[i].actionCode!),
                          style: GlobalStyles2.boldStyle.copyWith(
                              color: Theme.of(context).primaryColorDark,
                              fontSize: textSize,
                              fontWeight: FontWeight.w500),
                        ),
                        Text(
                          data[i].actionCode == "1770"
                              ? "+${processNumber(data[i].originalAmount.toString())}"
                              : "-${processNumber(data[i].withdrawAmount.toString())}",
                          style: GlobalStyles2.boldStyle.copyWith(
                              color: data[i].actionCode == "1770"
                                  ? ColorConstants().green3MBKE
                                  : Theme.of(context).primaryColorDark,
                              fontSize: textSize,
                              fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          convertDate(data[i].transactionDate.toString()),
                          style: GlobalStyles2.normalStyle.copyWith(
                            color: Theme.of(context).hintColor,
                            fontSize: textSize,
                          ),
                        ),
                        data[i].actionCode == "1770"
                            ? Container()
                            : Text(
                                "${LocaleKeys.term.tr()} ${data[i].term} ${data[i].termText} (${data[i].rate}%/${LocaleKeys.year.tr()})",
                                style: GlobalStyles2.normalStyle.copyWith(
                                  color: Theme.of(context).hintColor,
                                  fontSize: textSize - 1,
                                ),
                              )
                      ],
                    ),
                  ]),
                )
            ],
          )
        ],
      ),
    );
  }
}
