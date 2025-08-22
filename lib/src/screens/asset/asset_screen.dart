import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/asset/sub_screen/effectiveInvest_sub_screen.dart';
import 'package:msvn/src/screens/asset/sub_screen/portfolio_sub_screen.dart';
import 'package:msvn/src/screens/asset/sub_screen/purchasing_power_sub_screen.dart';
import 'package:msvn/src/screens/asset/sub_screen/summary_sub_screen.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:shared/modules/advertising/bloc/advertising/advertising_bloc_public.dart';
import 'package:shared/modules/asset/bloc/purchase_power/purchase_power_bloc_public.dart';
import 'sub_screen/cashBalance_sub_screen.dart';

class AssetScreen extends StatefulWidget {
  const AssetScreen({super.key});

  @override
  State<AssetScreen> createState() => _AssetScreenState();
}

class _AssetScreenState extends State<AssetScreen> {
  late AssetBloc assetBloc;
  late PurchasePowerBloc purchasePowerBloc;
  late int indexSelect;
  @override
  void initState() {
    for (int i = 0; i < subAccoutList.length; i++) {
      if (subAccoutList[i].accountNo == selectAccout) {
        indexSelect = i;
      } else {
        indexSelect = 0;
      }
    }
    super.initState();
    purchasePowerBloc = AssetBlocController().purchasePowerBloc;
    assetBloc = AssetBlocController().assetBloc;
    assetBloc
        .add(GetAllPortfolio(accountNo: subAccoutList[indexSelect].accountNo!));
    purchasePowerBloc.add(
        GetPurchasePower(accountNo: subAccoutList[indexSelect].accountNo!));
  }

  var isChecked = true;
  String getDuoi() {
    String us = subAccoutList[indexSelect].accountNo!;
    return us[us.length - 1];
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: getDuoi() == "6" ? 5 : 4,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AutoSizeText(
                LocaleKeys.assets.tr(),
                maxFontSize: 25,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants.white1MBKED),
              ),
              SizedBox(
                width: 16,
              ),
              SizedBox(
                  width: GetSize().getWidth(context) < 700
                      ? GetSize().getWidth(context) / 4
                      : GetSize().getWidth(context) / 5,
                  child: ChangeAccout(
                    onChange: (index) {
                      indexSelect = index;
                      setState(() {
                        indexSelect;
                      });
                      assetBloc.add(GetAllPortfolio(
                          accountNo: subAccoutList[index].accountNo!));
                    },
                  ))
            ],
          ),
          actions: [
            Checkbox(
              checkColor: ColorConstants().white1MBKE,
              activeColor: ColorConstants().yellow2MBKE,
              value: isChecked,
              onChanged: (bool? value) {
                setState(() {
                  isChecked = value!;
                });
              },
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
              child: Center(
                child: AutoSizeText(
                  LocaleKeys.total.tr(),
                  maxFontSize: 18,
                  minFontSize: 16,
                  style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants.white1MBKED,
                  ),
                ),
              ),
            ),
          ],
          bottom: TabBar(
            indicatorColor: Color(0xFFFECF00),
            isScrollable: true,
            indicatorSize: TabBarIndicatorSize.label,
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(width: 3.0, color: Color(0xFFFECF00)),
              insets: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            ),
            labelStyle: GlobalStyles.boldStyle.copyWith(
              fontSize: 14,
            ),
            labelColor: Color(0xFFFECF00),
            unselectedLabelColor: ColorConstants.grey6MBKED,
            tabs: <Widget>[
              Tab(
                text: LocaleKeys.summary.tr(),
              ),
              Tab(
                text: LocaleKeys.portfolio.tr(),
              ),
              if (getDuoi() == "6") ...[
                Tab(
                  text: LocaleKeys.purchasingPower.tr(),
                ),
              ],
              Tab(
                text: LocaleKeys.cashBalance.tr(),
              ),
              Tab(
                text: LocaleKeys.invest_Effects.tr(),
              ),
            ],
          ),
          elevation: 0,
        ),
        body: TabBarView(
          children: <Widget>[
            SummarySubScreen(),
            PortfolioSubScreen(
              assetBloc: assetBloc,
            ),
            if (getDuoi() == "6") ...[
              PurchasingPowerSubScreen(
                purchasePowerBloc: purchasePowerBloc,
                indexSelect: indexSelect,
              ),
            ],
            CashBalanceSubScreen(),
            EffectiveInvest()
          ],
        ),
      ),
    );
  }
}
