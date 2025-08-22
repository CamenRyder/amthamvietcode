// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:msvn/src/config/color_constants.dart';
// import 'package:msvn/src/screens/share_detail/widget/chart/chart_combine.dart';
// import 'package:shared/modules/index_resolution/models/index_resolution_model.dart';
// import 'package:shared/modules/stock_resolution/bloc/bloc_controller.dart';
// import 'package:shared/modules/stock_resolution/bloc/stock_resolution/stock_resolution_bloc_public.dart';
// import 'package:shared/modules/stock_resolution/model/stock_resolution_model.dart';

// class ChatCombineProvider extends StatefulWidget {
//   String stockSymbol;
//   ChatCombineProvider({super.key, required this.stockSymbol});

//   @override
//   State<ChatCombineProvider> createState() => _ChatCombineProviderState();
// }

// class _ChatCombineProviderState extends State<ChatCombineProvider> {
//   // late ResolutionBloc resolutionBloc;
//   late StockResolutionBloc stockResolutionBloc;
//   StockResolutionItem? stockResolutionItem;
//   List<IndexResolutionItem> resolution = [];
//   @override
//   void initState() {
//     // resolutionBloc = ResolutionBlocController().resolutionBloc;
//     stockResolutionBloc = StockResolutionController().stockResolutionBloc;
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     stockResolutionBloc
//         .add(GetStockResolution(codeExchanges: widget.stockSymbol));
//     return BlocBuilder<StockResolutionBloc, StockResolutionState>(
//         bloc: stockResolutionBloc,
//         builder: (BuildContext context, StockResolutionState state) {
//           print("stateee: " + state.toString());
//           if (state is StockResolutionGetDone) {
//             // stock = state.stock;
//             // resolution = state.resolutiones.result!;
//             return ChartCombineStock(
//               listResolution: state.resolutiones.result!,
//               priorIndex: 1,
//             );
//           } else {
//             return Center(
//               child: CircularProgressIndicator(
//                 color: ColorConstants().yellow2MBKE,
//               ),
//             );
//           }
//         });
//     //  BlocListener<StockResolutionBloc, StockResolutionState>(
//     //     bloc: marketTabBloc,
//     //     listener: (context, state) {
//     //       if (state is ChangeTabError) {
//     //         ShowToarCustom().showError(state.message);
//     //       }
//     //       // if (state is ChangeTabLoading) {
//     //       //   ShowToarCustom().showError("Loading...");
//     //       // }

//     //       if (state is ChangeTabDone) {
//     //         ShowToarCustom().showDone("done");
//     //         stock = state.stock;
//     //         resolution = state.resolutiones.result!;
//     //         setState(() {
//     //           resolution;
//     //         });
//     //         print("resolution: " + resolution.length.toString());
//     //       }
//     //     },
//     //     child: StockExchangeScreen(
//     //       // stock: stock!,
//     //       pagecontroller: widget.pagecontroller,
//     //       resolution: resolution,
//     //     )

//     //     // BlocBuilder<ResolutionBloc, ResolutionState>(
//     //     //     bloc: resolutionBloc,
//     //     //     builder: (BuildContext context, ResolutionState state) {
//     //     //       print("state: " + state.toString());
//     //     //       if (state is ResolutionGetDone) {
//     //     //         return StockExchangeScreen(
//     //     //           pagecontroller: widget.pagecontroller,
//     //     //           resolution: resolution,
//     //     //         );
//     //     //       }
//     //     //       if (state is ResolutionGetFailure) {
//     //     //         ShowToarCustom().showError(state.message);
//     //     //       }
//     //     //       return Scaffold(
//     //     //         backgroundColor: ColorConstants().black2MBKE,
//     //     //         body: Center(
//     //     //           child: CircularProgressIndicator(
//     //     //             color: ColorConstants().yellow2MBKE,
//     //     //           ),
//     //     //         ),
//     //     //       );
//     //     //     }),

//     //     );
//   }
// }
