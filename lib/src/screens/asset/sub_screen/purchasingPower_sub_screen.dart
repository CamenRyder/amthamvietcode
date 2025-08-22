// import 'package:flutter/material.dart';
// import 'package:msvn/main.dart';
// import 'package:msvn/src/config/code_error/res_code.dart';
// import 'package:msvn/src/enums/text_stock_exchange_type.dart';
// import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
// import 'package:msvn/src/screens/stock_exchange/widget/custom_text.dart';
// import 'package:msvn/src/widgets/change_account.dart';
// import 'package:shared/modules/asset/bloc/purchase_power/purchase_power_bloc_public.dart';
// import 'package:shared/modules/asset/models/purchase_power_model.dart';

// class PurchasingPowerSubScreen extends StatefulWidget {
//   PurchasePowerBloc purchasePowerBloc;
//   int indexSelect;
//   PurchasingPowerSubScreen(
//       {super.key, required this.purchasePowerBloc, required this.indexSelect});

//   @override
//   State<PurchasingPowerSubScreen> createState() =>
//       _PurchasingPowerSubScreenState();
// }

// class _PurchasingPowerSubScreenState extends State<PurchasingPowerSubScreen> {
//   List<String> _listBuy_CR = [
//     "BUY - CR: 50%",
//     "BUY - CR: 60%",
//     "BUY - CR: 70%",
//   ];
//   List<num> _listValueBuy_CR = [0, 0, 0];
//   List<String> _titles50 = [
//     LocaleKeys.assetFull.tr(),
//     "${LocaleKeys.assets.tr()} %P",
//     LocaleKeys.debt.tr(),
//     LocaleKeys.equityFull.tr(),
//     "${LocaleKeys.equity.tr()}} %P",
//     LocaleKeys.cashBalance.tr(),
//     "LMV %P",
//     LocaleKeys.collateral.tr(),
//     "AR T2",
//     "AP T2",
//     LocaleKeys.buyUnmatch.tr(),
//   ];
//   List<String> _titles60 = [
//     LocaleKeys.accruedInterest.tr(), //red
//     LocaleKeys.marginRequirement.tr(),
//     LocaleKeys.buyMR.tr(),
//     LocaleKeys.sellMR.tr(),
//     LocaleKeys.excessEquity.tr(), //blue
//     LocaleKeys.purchasingPower.tr(), //blue
//     LocaleKeys.callMargin.tr(),
//     LocaleKeys.shortageCall.tr(),
//     "AR T1 (15)",
//     "AP T1 (17)",
//     LocaleKeys.sellUnmatch.tr(),
//   ];
//   List<String> _titles70 = [
//     LocaleKeys.forceSell.tr(),
//     LocaleKeys.shortageForce.tr(),
//     "Call0 LMV (7)",
//     "Force0 LMV (8)",
//     LocaleKeys.marginRatio.tr(),
//     LocaleKeys.withdrawal.tr(),
//     LocaleKeys.action.tr(),
//     "AR (12)",
//     "AP (13)",
//     "ADV WD AP (19)"
//   ];

//   List<num> _values50 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];

//   List<num> _values60 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];

//   List<num> _values70 = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];

//   List<Widget> _createListWidget(List<num> listValue, List<String> listTitle) {
//     List<Widget> _list = [];
//     for (int i = 0; i < listTitle.length; i++) {
//       _list.add(
//         Padding(
//           padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//           child: Row(children: [
//             if (listTitle[i] == LocaleKeys.debt.tr() ||
//                 listTitle[i] == LocaleKeys.accruedInterest.tr()) ...[
//               CustomTextStockExchange(
//                   text: listTitle[i],
//                   textStockExchangeType: TextStockExchangeType.DOWN),
//             ] else if (listTitle[i] == LocaleKeys.excessEquity.tr() ||
//                 listTitle[i] == LocaleKeys.purchasingPower.tr()) ...[
//               CustomTextStockExchange(
//                   text: listTitle[i],
//                   textStockExchangeType: TextStockExchangeType.MIN),
//             ] else if (listTitle[i] == LocaleKeys.action.tr()) ...[
//               CustomTextStockExchange(
//                   text: listTitle[i],
//                   textStockExchangeType: TextStockExchangeType.PLAIN)
//             ] else ...[
//               CustomTextStockExchange(
//                 text: listTitle[i],
//               ),
//             ],
//             Spacer(),
//             CustomTextStockExchange(
//               text: listValue[i].convertNumber(),
//               textStockExchangeType: TextStockExchangeType.WHITE,
//             ),
//           ]),
//         ),
//       );
//     }

//     _list.add(SizedBox(
//       height: 10,
//     ));
//     return _list;
//   }

//   PurchasePowerModel? purchasePowerModel = null;
//   ScrollController scrollController = new ScrollController();
//   @override
//   void initState() {
//     // TODO: implement initState
//     widget.purchasePowerBloc.add(GetPurchasePower(
//         accountNo: subAccoutList[widget.indexSelect].accountNo!));

//     super.initState();
//   }

//   Widget build(BuildContext context) {
//     return BlocListener<PurchasePowerBloc, PurchasePowerState>(
//       bloc: widget.purchasePowerBloc,
//       listener: (context, state) {
//         print("FO_CM_PM_GetPurchasePowerResponse: " + state.toString());
//         if (state is PurchasePowerGetDone) {
//           print("FO_CM_PM_GetPurchasePowerResponse: aaaaa " +
//               state.purchasePowerResponse.purchasePowerModel!.totalAsset
//                   .toString());
//           setState(() {
//             purchasePowerModel =
//                 state.purchasePowerResponse.purchasePowerModel!;
//             _listValueBuy_CR = [
//               purchasePowerModel!.accEE50!,
//               purchasePowerModel!.accEE60!,
//               purchasePowerModel!.accEE70!,
//             ];
//             _values50 = [
//               purchasePowerModel!.totalAsset!,
//               purchasePowerModel!.grossAssets!,
//               purchasePowerModel!.debt!,
//               purchasePowerModel!.totalEquity!,
//               purchasePowerModel!.grossEquity!,
//               purchasePowerModel!.cashBalance!,
//               purchasePowerModel!.lMV!,
//               purchasePowerModel!.collateral!,
//               purchasePowerModel!.aRT2!,
//               purchasePowerModel!.aPT2!,
//               purchasePowerModel!.buyUnmatch!,
//             ];
//             _values60 = [
//               purchasePowerModel!.accruedInterest!,
//               purchasePowerModel!.mR!,
//               purchasePowerModel!.buyMr!,
//               purchasePowerModel!.sellMr!,
//               purchasePowerModel!.eE!,
//               purchasePowerModel!.pP!,
//               purchasePowerModel!.callMargin!,
//               purchasePowerModel!.shortageCall!,
//               purchasePowerModel!.aRT1!,
//               purchasePowerModel!.aPT1!,
//               purchasePowerModel!.sellUnmatch!,
//             ];
//             _values70 = [
//               purchasePowerModel!.callForceSell!,
//               purchasePowerModel!.shortageForce!,
//               purchasePowerModel!.callLmv!,
//               purchasePowerModel!.forceLmv!,
//               purchasePowerModel!.marginRatio!,
//               purchasePowerModel!.withdrawal!,
//               purchasePowerModel!.action!,
//               purchasePowerModel!.aR!,
//               purchasePowerModel!.aP!,
//               purchasePowerModel!.advWithdrawAP!,
//             ];
//           });

//           widget.purchasePowerBloc.emit(PurchasePowerInitial());
//         }
//       },
//       child: ListView(
//         controller: scrollController,
//         children: [
//           ExpansionTile(
//               title: CustomTextStockExchange(
//                   text: _listBuy_CR[0],
//                   style: GlobalStyles.normalStyle.copyWith(
//                       color: ColorConstants().yellow2MBKE,
//                       fontWeight: FontWeight.w500)),
//               trailing: CustomTextStockExchange(
//                   text: _listValueBuy_CR[0].convertNumber(),
//                   style: GlobalStyles.normalStyle.copyWith(
//                       color: ColorConstants().yellow2MBKE,
//                       fontWeight: FontWeight.w500)),
//               children: _createListWidget(_values50, _titles50)
//               //  [
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titles50[0],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: purchasePowerModel! == null
//               //             ? "dd"
//               //             : purchasePowerModel!!.totalAsset!.convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titles50[1],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: purchasePowerModel! == null
//               //             ? "-"
//               //             : purchasePowerModel!!.totalAsset!.convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titles50[2],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: purchasePowerModel! == null
//               //             ? "-"
//               //             : purchasePowerModel!!.totalAsset!.convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titles50[3],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: purchasePowerModel! == null
//               //             ? "-"
//               //             : purchasePowerModel!!.totalAsset!.convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titles50[4],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: purchasePowerModel! == null
//               //             ? "-"
//               //             : purchasePowerModel!!.totalAsset!.convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titles50[6],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: purchasePowerModel! == null
//               //             ? "-"
//               //             : purchasePowerModel!!.totalAsset!.convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titles50[7],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: purchasePowerModel! == null
//               //             ? "-"
//               //             : purchasePowerModel!!.totalAsset!.convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titles50[8],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: purchasePowerModel! == null
//               //             ? "-"
//               //             : purchasePowerModel!!.totalAsset!.convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titles50[9],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: purchasePowerModel! == null
//               //             ? "-"
//               //             : purchasePowerModel!!.totalAsset!.convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titles50[10],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: purchasePowerModel! == null
//               //             ? "-"
//               //             : purchasePowerModel!!.totalAsset!.convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               // ]
//               // //  <Widget>[
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titless[0],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: _values50[1].convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   ListTile(title: Text('This is tile number 1')),
//               // ],
//               ),
//           ExpansionTile(
//               title: CustomTextStockExchange(
//                   text: _listBuy_CR[1],
//                   style: GlobalStyles.normalStyle.copyWith(
//                       color: ColorConstants().yellow2MBKE,
//                       fontWeight: FontWeight.w500)),
//               trailing: CustomTextStockExchange(
//                   text: _listValueBuy_CR[1].convertNumber(),
//                   style: GlobalStyles.normalStyle.copyWith(
//                       color: ColorConstants().yellow2MBKE,
//                       fontWeight: FontWeight.w500)),
//               children: _createListWidget(_values60, _titles60)
//               //  <Widget>[
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titless[0],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: _values50[1].convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   ListTile(title: Text('This is tile number 1')),
//               // ],
//               ),
//           ExpansionTile(
//               title: CustomTextStockExchange(
//                   text: _listBuy_CR[2],
//                   style: GlobalStyles.normalStyle.copyWith(
//                       color: ColorConstants().yellow2MBKE,
//                       fontWeight: FontWeight.w500)),
//               trailing: CustomTextStockExchange(
//                   text: _listValueBuy_CR[2].convertNumber(),
//                   style: GlobalStyles.normalStyle.copyWith(
//                       color: ColorConstants().yellow2MBKE,
//                       fontWeight: FontWeight.w500)),
//               children: _createListWidget(_values70, _titles70)
//               //  <Widget>[
//               //   Padding(
//               //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//               //     child: Row(children: [
//               //       CustomTextStockExchange(
//               //         text: _titless[0],
//               //       ),
//               //       Spacer(),
//               //       CustomTextStockExchange(
//               //         text: _values50[1].convertNumber(),
//               //         textStockExchangeType: TextStockExchangeType.WHITE,
//               //       ),
//               //     ]),
//               //   ),
//               //   ListTile(title: Text('This is tile number 1')),
//               // ],
//               ),
//         ],
//       ),
//     );
//   }
// }
