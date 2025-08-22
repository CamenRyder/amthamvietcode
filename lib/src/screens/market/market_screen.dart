import 'package:flutter/material.dart';
import 'package:msvn/src/screens/market/widgets/body_market.dart';
import 'package:msvn/src/screens/stock_exchange/stock_exchange_provider.dart';

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  final PageController pagecontroller = PageController();
  @override
  Widget build(BuildContext context) {
    return PageView(
      /// [PageView.scrollDirection] defaults to [Axis.horizontal].
      /// Use [Axis.vertical] to scroll vertically.
      controller: pagecontroller,
      physics: NeverScrollableScrollPhysics(),
      children:  <Widget>[
        BodyMarketScreen(
          pagecontroller: pagecontroller,
        ),
        StockExchangeProvider(
          pagecontroller: pagecontroller,
        ),  
      ],
    );
  }
}
