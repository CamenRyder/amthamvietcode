// ignore_for_file: prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/text_stock_exchange_type.dart';
import 'package:msvn/src/screens/asset/widget/circle_chart.dart';
import 'package:msvn/src/screens/asset/widget/listview_portfolio.dart';
import 'package:msvn/src/screens/stock_exchange/widget/custom_text.dart';
import 'package:shared/modules/asset/bloc/portfolio/portfolio_bloc_public.dart';

class PortfolioSubScreen extends StatefulWidget {
  AssetBloc assetBloc;
  PortfolioSubScreen({super.key, required this.assetBloc});

  @override
  State<PortfolioSubScreen> createState() => _PortfolioSubScreenState();
}

class _PortfolioSubScreenState extends State<PortfolioSubScreen> {
  int index = 0;
  final PageController pagecontroller = PageController();
  ScrollController scrollController = new ScrollController();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) { 
    return BlocBuilder<AssetBloc, AssetState>(
        bloc: widget.assetBloc,
        builder: (BuildContext context, AssetState state) {
          print("AssetState: " + state.toString());
          if (state is PortfolioGetAllDone) {
            return CustomScrollView(
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate([
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomTextStockExchange(
                            text: LocaleKeys.investValue.tr(),
                          ),
                          CustomTextStockExchange(
                            text: state.assetCashBalanceResponse.result!
                                .cashBalanceTotal!
                                .convertNumber(),
                            textStockExchangeType: TextStockExchangeType.WHITE,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomTextStockExchange(
                            text: LocaleKeys.marketValue.tr(),
                          ),
                          CustomTextStockExchange(
                            text: state.assetCashBalanceResponse.result!
                                .holdingMarketValue!
                                .convertNumber(),
                            textStockExchangeType: TextStockExchangeType.WHITE,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomTextStockExchange(
                            text: LocaleKeys.profitOLoss.tr(),
                          ),
                          CustomTextStockExchange(
                            text: state
                                .assetCashBalanceResponse.result!.profitLoss!
                                .convertNumber(),
                            textStockExchangeType: TextStockExchangeType.UP,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomTextStockExchange(
                            text: "%${LocaleKeys.profitOLoss.tr()}",
                          ),
                          CustomTextStockExchange(
                            text: state.assetCashBalanceResponse.result!
                                    .profitLossPercent!
                                    .convertNumber() +
                                "%",
                            textStockExchangeType: TextStockExchangeType.UP,
                          ),
                        ],
                      ),
                    ),
                  ]),
                ),
                SliverList(
                  delegate: SliverChildListDelegate([
                    if (index == 0) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                        child: InkWell(
                          onTap: () {
                            pagecontroller.animateToPage(
                              1,
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                            setState(() {
                              index = 1;
                            });
                          },
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                  "assets/images/svg/listview_icon.svg",
                                  height: 20,
                                  color: Colors.yellow),
                              SizedBox(
                                width: 10,
                              ),
                              AutoSizeText(
                                minFontSize: 14,
                                maxFontSize: 18,
                                LocaleKeys.portfolio_chart.tr(),
                                style: GlobalStyles.normalStyle
                                    .copyWith(color: Colors.yellow),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    if (index == 1) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                        child: InkWell(
                          onTap: () {
                            pagecontroller.animateToPage(
                              0,
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );

                            setState(() {
                              index = 0;
                            });
                          },
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                  "assets/images/svg/piechart_icon.svg",
                                  height: 20,
                                  color: Colors.yellow),
                              SizedBox(
                                width: 10,
                              ),
                              AutoSizeText(
                                minFontSize: 14,
                                maxFontSize: 18,
                                LocaleKeys.portfolioByListview.tr(),
                                style: GlobalStyles.normalStyle
                                    .copyWith(color: Colors.yellow),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ]
                  ]),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height:
                        index == 1 ? 270 : GetSize().getHeight(context) * 2 / 3,
                    child: PageView(
                      /// [PageView.scrollDirection] defaults to [Axis.horizontal].
                      /// Use [Axis.vertical] to scroll vertically.
                      controller: pagecontroller,
                      physics: NeverScrollableScrollPhysics(),
                      children: <Widget>[
                        DataGiridSummary(
                            portfolioItemes:
                                state.portfolioModelResponse.result!.itemList!,
                            assetBloc: widget.assetBloc),
                        PieChartSample(
                            portfolioItemes:
                                state.portfolioModelResponse.result!.itemList!),
                      ],
                    ),
                  ),
                ),
              ],
            );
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
