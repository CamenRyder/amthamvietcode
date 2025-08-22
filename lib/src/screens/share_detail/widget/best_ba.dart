import 'package:flutter/material.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/screens/place_order/place_order_provider.dart';
import 'package:msvn/src/screens/share_detail/widget/chart/best_bird_ask_chart.dart';
import 'package:msvn/src/screens/share_detail/widget/chart/chart100.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_bloc_public.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';
import 'package:msvn/main.dart';
import 'package:shared/socket_stockboard/model/stockboard_model.dart';

class BestBA extends StatefulWidget {
  String stockSymbol;
  PriceboardItemModel? priceboardItemModel;
  Stocks? stockInfoItem;
  PlaceOrderBloc? placeOrderBloc;
  Function(num, StockOrderType) onTap;
  BestBA(
      {super.key,
      this.stockInfoItem,
      this.placeOrderBloc,
      required this.stockSymbol,
      required this.onTap, PriceboardItemModel? priceboardItemModel});

  @override
  State<BestBA> createState() => _BestBAState();
}

class _BestBAState extends State<BestBA> {
  late double bestBidVol1;
  late double bestBidVol2;
  late double bestBidVol3;
  late double bestOfferVol1;
  late double bestOfferVol2;
  late double bestOfferVol3;
  late double bestOfferPrice1;
  late double bestOfferPrice2;
  late double bestOfferPrice3;
  late double bestBidPrice1;
  late double bestBidPrice2;
  late double bestBidPrice3;
  @override
  void initState() {
    showBAValue(widget.stockInfoItem);
    // TODO: implement initState
    super.initState();
  }

  showBAValue(Stocks? stockInfoFromBlocBuilder) {
    widget.stockInfoItem = stockInfoFromBlocBuilder;
    bestBidVol1 = 0;
    bestBidVol2 = 0;
    bestBidVol3 = 0;
    bestOfferVol1 = 0;
    bestOfferVol2 = 0;
    bestOfferVol3 = 0;
    bestOfferPrice1 = 0;
    bestOfferPrice2 = 0;
    bestOfferPrice3 = 0;
    bestBidPrice1 = 0;
    bestBidPrice2 = 0;
    bestBidPrice3 = 0;
    if (widget.stockInfoItem != null) {
      //Offer or Ask
      if ((widget.stockInfoItem?.a?.length ?? 0) >= 2) {
        bestOfferPrice1 = (widget.stockInfoItem?.a?[0] ?? 0).toDouble();
        bestOfferVol1 = (widget.stockInfoItem?.a?[1] ?? 0).toDouble();
      }
      if ((widget.stockInfoItem?.a?.length ?? 0) >= 4) {
        bestOfferPrice2 = (widget.stockInfoItem?.a?[2] ?? 0).toDouble();
        bestOfferVol2 = (widget.stockInfoItem?.a?[3] ?? 0).toDouble();
      }
      if ((widget.stockInfoItem?.a?.length ?? 0) >= 6) {
        bestOfferPrice3 = (widget.stockInfoItem?.a?[4] ?? 0).toDouble();
        bestOfferVol3 = (widget.stockInfoItem?.a?[5] ?? 0).toDouble();
      }
      //Bid
      if ((widget.stockInfoItem?.b?.length ?? 0) >= 2) {
        bestBidPrice1 = (widget.stockInfoItem?.b?[0] ?? 0).toDouble();
        bestBidVol1 = (widget.stockInfoItem?.b?[1] ?? 0).toDouble();
      }
      if ((widget.stockInfoItem?.b?.length ?? 0) >= 4) {
        bestBidPrice2 = (widget.stockInfoItem?.b?[2] ?? 0).toDouble();
        bestBidVol2 = (widget.stockInfoItem?.b?[3] ?? 0).toDouble();
      }
      if ((widget.stockInfoItem?.b?.length ?? 0) >= 6) {
        bestBidPrice3 = (widget.stockInfoItem?.b?[4] ?? 0).toDouble();
        bestBidVol3 = (widget.stockInfoItem?.b?[5] ?? 0).toDouble();
      }
    }
  }

  num searchMax(bool isVol) {
    if (isVol == true) {
      num max = bestBidVol1;
      if (max < bestBidVol2) {
        max = bestBidVol2;
      }
      if (max < bestBidVol3) {
        max = bestBidVol3;
      }
      // print("bestBidVol max: " + max.toString());
      return max;
    } else {
      num max = bestOfferVol1;
      if (max < bestOfferVol2) {
        max = bestOfferVol2;
        // print("offer 2");
      }
      if (max < bestOfferVol3) {
        max = bestOfferVol3;
        // print("offer 3");
      }
      if (max == 0) {
        return 1;
      } else {
        return max;
      }
    }
  }

  countRatio1() {
    String ratio = "0";
    num sum1 = bestBidVol1 + bestBidVol2 + bestBidVol3;

    num sum2 = bestOfferVol1 + bestOfferVol2 + bestOfferVol3;
    if (sum1 + sum2 != 0) {
      ratio = double.parse((sum1 / (sum1 + sum2) * 100).toString())
          .toStringAsFixed(1);
    } else {
      ratio = "0";
    }
    return double.parse(ratio);
  }

  countRatio2() {
    String ratio = "0";
    num sum1 = bestBidVol1 + bestBidVol2 + bestBidVol3;

    num sum2 = bestOfferVol1 + bestOfferVol2 + bestOfferVol3;
    if (sum1 + sum2 != 0) {
      ratio = double.parse((sum2 / (sum1 + sum2) * 100).toString())
          .toStringAsFixed(1);
    } else {
      ratio = "0";
    }
    return double.parse(ratio);
  }

  int trade(num numTrade, bool isVol) {
    try {
      int a = int.parse(
          double.parse((numTrade / searchMax(isVol) * 10).toString())
              .toStringAsFixed(0));
      if (isVol == false) {}

      return a;
    } catch (e) {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.placeOrderBloc != null) {
      return BlocListener<PlaceOrderBloc, PlaceOrderState>(
        bloc: widget.placeOrderBloc,
        listener: (BuildContext context, PlaceOrderState state) {
          if (state is GetAllDone) {
            print("d");
            //showBA Value(state.priceboardItem Model);
          }
          if (state is GetStockInformationDone) {
            showBAValue(state.stockInformationResponse);
          }
        },
        child: Container(
          // padding:
          //     const EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              BestBirdAskChart(
                ratio: countRatio1(),
                raito2: countRatio2(),
              ),
              SizedBox(
                height: 10,
              ),
              Column(
                children: [
                  Chart100(
                    onTap: (price, stockType) {
                      widget.onTap(price, stockType);
                    },
                    raitoGreen: trade(bestBidVol1, true),
                    raitoRed: trade(bestOfferVol1, false),
                    bestBidVol: bestBidVol1,
                    bestBidPrice: bestBidPrice1 / 1000,
                    bestOfferPrice: bestOfferPrice1 / 1000,
                    bestOfferVol: bestOfferVol1,
                    ref: widget.stockInfoItem == null
                        ? 0
                        : widget.stockInfoItem!.r ?? 0,
                  ),
                  Chart100(
                    onTap: (price, stockType) {
                      widget.onTap(price, stockType);
                    },
                    bestBidVol: bestBidVol2,
                    bestBidPrice: bestBidPrice2 / 1000,
                    bestOfferPrice: bestOfferPrice2 / 1000,
                    bestOfferVol: bestOfferVol2,
                    raitoGreen: trade(bestBidVol2, true),
                    raitoRed: trade(bestOfferVol2, false),
                    ref: widget.stockInfoItem == null
                        ? 0
                        : widget.stockInfoItem!.r ?? 0 / 1000,
                  ),
                  Chart100(
                    onTap: (price, stockType) {
                      widget.onTap(price, stockType);
                    },
                    bestBidVol: bestBidVol3,
                    bestBidPrice: bestBidPrice3 / 1000,
                    bestOfferPrice: bestOfferPrice3 / 1000,
                    bestOfferVol: bestOfferVol3,
                    raitoGreen: trade(bestBidVol3, true),
                    raitoRed: trade(bestOfferVol3, false),
                    ref: widget.stockInfoItem == null
                        ? 0
                        : widget.stockInfoItem!.r ?? 0 / 1000,
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    } else {
      return Container(
        // padding:
        //     const EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 10),
        child: Column(
          children: [
            BestBirdAskChart(
              ratio: countRatio1(),
              raito2: countRatio2(),
            ),
            SizedBox(
              height: 10,
            ),
            Column(
              children: [
                Chart100(
                  onTap: (_price, _stockType) {
                    widget.onTap(_price, _stockType);
                  },
                  raitoGreen: trade(bestBidVol1, true),
                  raitoRed: trade(bestOfferVol1, false),
                  bestBidVol: bestBidVol1,
                  bestBidPrice: bestBidPrice1 / 1000,
                  bestOfferPrice: bestOfferPrice1 / 1000,
                  bestOfferVol: bestOfferVol1,
                  ref: widget.stockInfoItem == null
                      ? 0
                      : widget.stockInfoItem!.r ?? 0 / 1000,
                ),
                Chart100(
                  onTap: (_price, _stockType) {
                    widget.onTap(_price, _stockType);
                  },
                  bestBidVol: bestBidVol2,
                  bestBidPrice: bestBidPrice2 / 1000,
                  bestOfferPrice: bestOfferPrice2 / 1000,
                  bestOfferVol: bestOfferVol2,
                  raitoGreen: trade(bestBidVol2, true),
                  raitoRed: trade(bestOfferVol2, false),
                  ref: widget.stockInfoItem == null
                      ? 0
                      : widget.stockInfoItem!.r ?? 0 / 1000,
                ),
                Chart100(
                  onTap: (_price, _stockType) {
                    widget.onTap(_price, _stockType);
                  },
                  bestBidVol: bestBidVol3,
                  bestBidPrice: bestBidPrice3 / 1000,
                  bestOfferPrice: bestOfferPrice3 / 1000,
                  bestOfferVol: bestOfferVol3,
                  raitoGreen: trade(bestBidVol3, true),
                  raitoRed: trade(bestOfferVol3, false),
                  ref: widget.stockInfoItem == null
                      ? 0
                      : widget.stockInfoItem!.r ?? 0 / 1000,
                ),
              ],
            ),
          ],
        ),
      );
    }
  }
}
