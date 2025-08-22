import 'package:flutter/material.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/screens/share_detail/share_detail_sreen.dart';
import 'package:shared/modules/index_resolution/models/index_resolution_model.dart';
import 'package:shared/modules/stock_resolution/bloc/stock_resolution/stock_resolution_bloc_public.dart';
import 'package:shared/modules/stock_resolution/model/stock_resolution_model.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/trade_log/bloc/trade_log_socket/trade_log_socket_bloc.dart';

class ShareDetailProvider extends StatefulWidget {
  String stockSymbol;
  ShareDetailProvider({super.key, required this.stockSymbol});

  @override
  State<ShareDetailProvider> createState() => _ShareDetailProviderState();
}

class _ShareDetailProviderState extends State<ShareDetailProvider> {
  // late ResolutionBloc resolutionBloc;
  late StockResolutionBloc stockResolutionBloc;
  StockResolutionItem? stockResolutionItem;
  List<IndexResolutionItem> resolution = [];
  TradeLogSocketBloc tradeLogSocketBloc =
      TradeLogController().tradeLogSocketBloc;
  @override
  void initState() {
    // resolutionBloc = ResolutionBlocController().resolutionBloc;
    stockResolutionBloc = StockResolutionController().stockResolutionBloc;
    stockResolutionBloc
        .add(GetStockResolution(codeExchanges: widget.stockSymbol));
    HubConnectionCustomController().hubConnectioBloc.unSubTradeLogStock();
    HubConnectionCustomController()
        .hubConnectioBloc
        .subTradeLogStock(widget.stockSymbol);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StockResolutionBloc, StockResolutionState>(
        bloc: stockResolutionBloc,
        builder: (BuildContext context, StockResolutionState state) {
          print("stateee: " + state.toString());
          if (state is StockResolutionGetDone) {
            // stock = state.stock;
            // resolution = state.resolutiones.result!;
            return ShareDetailScreen(
              tradeLogSocketBloc: tradeLogSocketBloc,
              stockResolutionBloc: stockResolutionBloc,
              stockSymbol: state.priceboardItemModel!.stockSymbol!,
              resolutiones: state.resolutiones,
              priceboardItemModel: state.priceboardItemModel,
              staticResponse: state.staticResponse,
            );
          } else if (state is StockResolutionGetFailure) {
            showErrorDialog(
                context, getCodeECS(int.parse(state.retCode ?? "2")), () {
              Navigator.pop(context);
            });

            return Scaffold(
                appBar: AppBar(
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  // title: leading(),
                  centerTitle: false,
                  // actions: [
                  //   action(),
                  // ],
                ),
                // backgroundColor: ColorConstants().black2MBKE,
                body: Center(
                  child: Text(
                    LocaleKeys.not_found_data.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 14, color: ColorConstants().white1MBKE),
                  ),
                ));
          } else if (state is StockResolutionLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: ColorConstants().yellow2MBKE,
              ),
            );
          }
          {
            return Scaffold(
                appBar: AppBar(
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  // title: leading(),
                  centerTitle: false,
                  // actions: [
                  //   action(),
                  // ],
                ),
                // backgroundColor: ColorConstants().black2MBKE,
                body: Center(
                  child: Text(
                    LocaleKeys.not_found_data.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 14, color: ColorConstants().white1MBKE),
                  ),
                ));
          }
        });
    //  BlocListener<StockResolutionBloc, StockResolutionState>(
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
    // return Scaffold(
    //   backgroundColor: ColorConstants().black2MBKE,
    //   body: Center(
    //     child: CircularProgressIndicator(
    //       color: ColorConstants().yellow2MBKE,
    //     ),
    //   ),
    //     //       );
    //     //     }),

    //     );
  }
}
