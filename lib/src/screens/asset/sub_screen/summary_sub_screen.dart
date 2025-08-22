import 'dart:math';
 
import 'package:flutter/material.dart'; 
import 'package:msvn/main.dart'; 
import 'package:msvn/src/enums/text_stock_exchange_type.dart';
import 'package:msvn/src/screens/stock_exchange/widget/custom_text.dart';
import 'package:msvn/src/widgets/change_account.dart'; 
import 'package:shared/modules/asset/bloc/portfolio/portfolio_bloc_public.dart';

class SummarySubScreen extends StatefulWidget {
  const SummarySubScreen({super.key});

  @override
  State<SummarySubScreen> createState() => _SummarySubScreenState();
}

class _SummarySubScreenState extends State<SummarySubScreen> {
  late AssetBloc assetBloc;
  List<String> title = [
    LocaleKeys.cashBalance.tr(),
    LocaleKeys.accountPayable.tr(),
    LocaleKeys.stocks.tr(),
    LocaleKeys.NAV.tr(),
    LocaleKeys.profitOLoss.tr()
  ];
  int index = 0;
  @override
  void initState() {
    super.initState();
    assetBloc = AssetBlocController().assetBloc!;
    assetBloc.add(GetPortfolio(accountNo: subAccoutList[0].accountNo!));
  }

  final PageController pagecontroller = PageController();
  ScrollController scrollController = new ScrollController();
  @override
  Widget build(BuildContext context) {
    return BlocListener<AssetBloc, AssetState>(
      bloc: assetBloc,
      listener: (BuildContext context, AssetState state) {
        if (state is PortfolioGetDone) {}
      },
      child: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: Row(children: [
                  CustomTextStockExchange(
                    text: title[index],
                  ),
                  Spacer(),
                  CustomTextStockExchange(
                    text: ((Random().nextInt(2000000) + 50) * 1000)
                        .convertNumber(),
                    textStockExchangeType: TextStockExchangeType.WHITE,
                  ),
                ]),
              );
            }, childCount: title.length),
          ),
        ],
      ),
    );
  }
}
