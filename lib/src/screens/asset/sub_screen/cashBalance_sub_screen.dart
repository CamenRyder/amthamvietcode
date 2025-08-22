import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:msvn/src/app.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/enums/text_stock_exchange_type.dart';
import 'package:msvn/src/screens/stock_exchange/widget/custom_text.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:shared/main.dart';
import 'package:shared/modules/asset/bloc/cash_balance/cash_balance_event.dart';
import 'package:shared/modules/asset/bloc/cash_balance/cash_balance_state.dart';
import 'package:shared/modules/asset/models/asset_cashBalance.dart';

class CashBalanceSubScreen extends StatefulWidget {
  const CashBalanceSubScreen({super.key});

  @override
  State<CashBalanceSubScreen> createState() => _CashBalanceSubScreenState();
}

class _CashBalanceSubScreenState extends State<CashBalanceSubScreen> {
  late CashBalanceBloc cashBalanceBloc;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    cashBalanceBloc = AssetBlocController().cashBalanceBloc!;
    cashBalanceBloc.add(GetCashBalance(accountNo: subAccoutList[0].accountNo!));
  }

  @override
  Widget build(BuildContext context) {
    List<String> titles = [
      LocaleKeys.buyCredit.tr(),
      LocaleKeys.cashAvailable.tr(),
      LocaleKeys.payment.tr(),
      LocaleKeys.debt.tr(),
      "T2 WTR",
      "T2 WTS",
      "T1 WTR",
      "T1 WTS"
    ];
    List<String> values = [
      "818,057",
      "1,222,302",
      "1,070,552",
      "-",
      "1,222,302",
      "1,070,552",
      "785,752",
      "284,800"
    ];
    _createValue(AssetCashBalanceItem _item) {
      values[0] = nfDouble.format((_item.total));
      values[1] = nfDouble.format((_item.cashBalance));
      values[2] = nfDouble.format((_item.payment));
      values[3] = nfDouble.format((_item.deficit));
      values[4] = nfDouble.format((_item.wTRT2));
      values[5] = nfDouble.format((_item.wTST2));
      values[6] = nfDouble.format((_item.wTRT1));
      values[7] = nfDouble.format((_item.wTST1));
    }

    return BlocBuilder<CashBalanceBloc, CashBalanceState>(
        bloc: cashBalanceBloc,
        builder: (BuildContext context, CashBalanceState state) {
          if (state is CashBalanceGetDone) {
            _createValue(state.assetCashBalanceResponse.result!);
            return ListView.builder(
              itemCount: titles.length,
              itemBuilder: ((context, index) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  child: Row(children: [
                    CustomTextStockExchange(
                      text: titles[index],
                    ),
                    Spacer(),
                    CustomTextStockExchange(
                      text: values[index],
                      textStockExchangeType: TextStockExchangeType.WHITE,
                    ),
                  ]),
                );
              }),
            );
          } else if (state is CashBalanceError) {
            return Text("ERO");
          } else {
            return Scaffold(
              body: Center(
                child: CircularProgressIndicator(
                  color: ColorConstants().yellow2MBKE,
                ),
              ),
            );
          }
        });
  }
}
