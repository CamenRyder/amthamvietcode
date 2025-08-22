import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/navigator_screen.dart';
import 'package:msvn/src/screens/stock_exchange/stock_exchange_screen.dart';
import 'package:shared/modules/index_getIndex/model/index_getIndexes.dart';
import 'package:shared/modules/index_resolution/models/index_resolution_model.dart';
import 'package:shared/modules/market/bloc/market_tab/market_tab_bloc_public.dart';

class StockExchangeProvider extends StatefulWidget {
  PageController pagecontroller;
  StockExchangeProvider({super.key, required this.pagecontroller});

  @override
  State<StockExchangeProvider> createState() => _StockExchangeProviderState();
}

class _StockExchangeProviderState extends State<StockExchangeProvider> {
  // late ResolutionBloc resolutionBloc;
  late MarketTabBloc marketTabBloc;
  Stock? stock;
  List<IndexResolutionItem> resolution = [];
  @override
  void initState() {
    // TODO: implement initState
    // resolutionBloc = ResolutionBlocController().resolutionBloc;
    marketTabBloc = MarketTabBlocController().marketTabBloc;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // resolutionBloc.add(GetResolution(codeExchanges: 'VN30'));
    return WillPopScope(
      onWillPop: () async {
        return await Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
                builder: (context) => NavigatorScreen(
                      selectIndex: 0,
                    )),
            (route) => false);
      },
      child: BlocBuilder<MarketTabBloc, MarketTabState>(
          bloc: MarketTabBlocController().marketTabBloc,
          builder: (BuildContext context, MarketTabState state) {
            if (state is ChangeTabDone) {
              print("duy nghe: " + state.market);
              stock = state.stock;
              resolution = state.resolutiones.result!;
              return StockExchangeScreen(
                market: searchMarketModelWithMarket(state.market),
                stock: state.stock,
                pagecontroller: widget.pagecontroller,
                resolution: state.resolutiones.result ?? [],
                marketTabBloc: marketTabBloc,
              );
            } else {
              return Scaffold(
                backgroundColor: ColorConstants().black2MBKE,
                body: Center(
                  child: CircularProgressIndicator( 
                    color: ColorConstants().yellow2MBKE,
                  ),
                ),
              );
            }
          }),
    );
    //  BlocListener<MarketTabBloc, MarketTabState>(
    //     bloc: marketTabBloc,
    //     listener: (context, state) {
    //       if (state is ChangeTabError) {
    //         ShowToarCustom().showError(state.message);
    //       }
    //       // if (state is ChangeTabLoading) {
    //       //   ShowToarCustom().showError("Loading...");
    //       // }

    //       if (state is ChangeTabDone) {
    //         ShowToarCustom().showDone("done");
    //         stock = state.stock;
    //         resolution = state.resolutiones.result!;
    //         setState(() {
    //           resolution;
    //         });
    //         print("resolution: " + resolution.length.toString());
    //       }
    //     },
    //     child: StockExchangeScreen(
    //       // stock: stock!,
    //       pagecontroller: widget.pagecontroller,
    //       resolution: resolution,
    //     )

    //     // BlocBuilder<ResolutionBloc, ResolutionState>(
    //     //     bloc: resolutionBloc,
    //     //     builder: (BuildContext context, ResolutionState state) {
    //     //       print("state: " + state.toString());
    //     //       if (state is ResolutionGetDone) {
    //     //         return StockExchangeScreen(
    //     //           pagecontroller: widget.pagecontroller,
    //     //           resolution: resolution,
    //     //         );
    //     //       }
    //     //       if (state is ResolutionGetFailure) {
    //     //         ShowToarCustom().showError(state.message);
    //     //       }
    //     //       return Scaffold(
    //     //         backgroundColor: ColorConstants().black2MBKE,
    //     //         body: Center(
    //     //           child: CircularProgressIndicator(
    //     //             color: ColorConstants().yellow2MBKE,
    //     //           ),
    //     //         ),
    //     //       );
    //     //     }),

    //     );
  }
}
