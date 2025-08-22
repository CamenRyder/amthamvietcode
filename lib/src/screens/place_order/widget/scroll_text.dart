import 'dart:async';
import 'package:msvn/main.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/enums/webTrandingStatus.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_bloc_public.dart';

class ScollText extends StatefulWidget {
  PlaceOrderBloc placeOrderBloc;
  ScollText({super.key, required this.placeOrderBloc});

  @override
  State<ScollText> createState() => _ScollTextState();
}

class _ScollTextState extends State<ScollText> {
  int _currentPage = 0;
  Timer? _timer;
  String _statusClose = "";
  PageController _pageController = PageController(
    initialPage: 0,
  );

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 5), (Timer timer) {
      widget.placeOrderBloc.add(
        GetIndexStock(
          indexList: [listMarketModel[_currentPage].marketCode],
        ),
      );
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PlaceOrderBloc, PlaceOrderState>(
      bloc: widget.placeOrderBloc,
      listener: (context, state) {
        if (state is IndexGetStockDone) {
          _statusClose = state.indexeses.stockes![0].webTradingStatus ?? "";
          if (_currentPage < 4) {
            _currentPage++;
          } else {
            _currentPage = 0;
          }
          _pageController.animateToPage(
            _currentPage,
            duration: Duration(milliseconds: 450),
            curve: Curves.easeIn,
          );
        }
      },
      child: PageView.builder(
        controller: _pageController,
        itemCount: 3,
        itemBuilder: (BuildContext context, int index) {
          return AutoSizeText(
            "• ${listMarketModel[index * 2].marketName} ${getWebTradingStatus(_statusClose)}",
            maxFontSize: 18,
            minFontSize: 14,
            style: GlobalStyles.boldStyle
                .copyWith(color: ColorConstants().yellow2MBKE),
          );
        },
      ),
    );
  }
}
