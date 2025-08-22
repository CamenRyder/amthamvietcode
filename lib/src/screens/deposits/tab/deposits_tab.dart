// import 'dart:async';
// import 'package:image_gallery_saver/image_gallery_saver.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:shared/globals.dart' as globals;
// import 'package:msvn/main.dart';
// import 'package:msvn/src/screens/beneficiary_information/beneficiary_information_provider.dart';
// import 'package:msvn/src/widgets/constants.dart';
// import 'package:msvn/src/widgets/currency_input_formatter.dart';
// import 'package:msvn/src/widgets/load_icon.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';
// import 'package:shared/modules/deposits/model/bank_account_deposit_model.dart';
// import 'package:shared/modules/deposits/model/bank_model_response.dart';
// import 'package:shared/modules/deposits/model/deposit_money_model.dart';
// import 'package:shared/modules/deposits/model/deposit_purpose_model.dart';
// import '../model/deposit_view_model.dart';

// class DepositsTab extends StatefulWidget {
//   DepositsBloc depositsBloc;
//   DepositMoneyModel? depositMoneyModel;
//   DepositsViewModel? depositsViewModel;
//   TextEditingController amountController;
//   // MethodChannel channel;
//   String purpose;
//   String bankAccountId;
//   String accountNo;
//   String bankCode;
//   SubAccountBloc subAccountBloc;
//   List<BankDepositItem> listBankDepositItem;
//   List<DepositPurposeItem>? listDepositPurposeItem;
//   List<BankAccountDepositItem> listBankAccount;
//   DepositsTab(
//       {super.key,
//       required this.depositsBloc,
//       required this.depositMoneyModel,
//       this.depositsViewModel,
//       required this.amountController,
//       // required this.channel,
//       required this.purpose,
//       required this.accountNo,
//       required this.bankCode,
//       required this.bankAccountId,
//       required this.subAccountBloc,
//       required this.listBankDepositItem,
//       required this.listDepositPurposeItem,
//       required this.listBankAccount});

//   @override
//   State<DepositsTab> createState() => _DepositsTabState();
// }

// statStusCode() {}

// class _DepositsTabState extends State<DepositsTab> {
//   RefreshController _refreshController =
//       RefreshController(initialRefresh: false);
//   void _onRefresh() async {
//     Timer.periodic(Duration(milliseconds: 150), (timer) {
//       if (widget.depositsBloc.state is DepositsInitial) {
//       } else {
//         timer.cancel();
//         _refreshController.refreshCompleted();
//       }
//     });
//   }

//   final GlobalKey<TooltipState> tooltipkey = GlobalKey<TooltipState>();
//   final GlobalKey<FormState> _key = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//         onTap: () {
//           print("duy");
//           _getData(
//             widget.accountNo,
//             _convertNumAmount(),
//             widget.bankAccountId,
//             widget.bankCode,
//             widget.purpose,
//             globals.customerName,
//           );
//           FocusManager.instance.primaryFocus?.unfocus();
//         },
//         child: MediaQuery(
//             data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//             child: SmartRefresher(
//               enablePullDown: true,
//               enablePullUp: false,
//               controller: _refreshController,
//               onRefresh: _onRefresh,
//               child: Form(
//                 key: _key,
//                 child: Column(
//                   children: [
//                     Column(
//                       children: [
//                         SizedBox(
//                           height: 10,
//                         ),

//                         Theme(
//                           data: Theme.of(context).copyWith(
//                               textSelectionTheme: TextSelectionThemeData(
//                                   selectionColor: ColorConstants().mainColor)),
//                           child: TextFormField(
//                             controller: widget.amountController,

//                             onFieldSubmitted: (value) {
//                                _getData(
//             widget.accountNo,
//             _convertNumAmount(),
//             widget.bankAccountId,
//             widget.bankCode,
//             widget.purpose,
//             globals.customerName,
//           );
//                               FocusManager.instance.primaryFocus?.unfocus;
//                               // getNewIDepositCalculations();
//                             },
//                             // maxLength: 15,
//                             inputFormatters: <TextInputFormatter>[
//                               FilteringTextInputFormatter.digitsOnly,
//                               NumericTextFormatter(
//                                   // maxValue: 99999999
//                                   )
//                             ],
//                             // controller: widget.textEditingController,
//                             textAlign: TextAlign.center,
//                             style: GlobalStyles.normalStyle.copyWith(
//                               color: ColorConstants().mainColor,
//                               fontSize: 28,
//                             ),

//                             cursorColor: Theme.of(context).primaryColorDark,
//                             keyboardType: TextInputType.number,
//                             validator: (value) => value!.isEmpty ? "" : null,
//                             decoration: InputDecoration(
//                               focusedBorder: UnderlineInputBorder(
//                                 borderSide: BorderSide(
//                                     width: 1,
//                                     color: ColorConstants().mainColor),
//                               ),
//                               enabledBorder: UnderlineInputBorder(
//                                 borderSide: BorderSide(
//                                     width: 1,
//                                     color: ColorConstants().mainColor),
//                               ),
//                               counterText: "",
//                               hintText: LocaleKeys.enter_the_amount.tr(),
//                               hintStyle: GlobalStyles.normalStyle.copyWith(
//                                 color: ColorConstants().grey1MBKE,
//                                 fontSize: 28,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(
//                           height: 20,
//                         ),
//                         //Base 64
//                         if (widget.depositsBloc.state is DepositsLoading ||
//                             widget.depositsViewModel == null) ...[
//                           SizedBox(
//                             height: 250,
//                             width: 250,
//                             child: LoadIcon(),
//                           ),
//                         ] else ...[
//                           SizedBox(
//                             height: 250,
//                             width: 250,
//                             child:
//                                 Image.memory(widget.depositsViewModel!.qrCode),
//                           ),
//                           SizedBox(
//                             height: 15,
//                           ),
//                           SizedBox(
//                             width: 250,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                               children: [
//                                 InkWell(
//                                   onTap: () {
//                                     _saveImage(context,
//                                         widget.depositsViewModel!.qrCode);
//                                   },
//                                   child: Row(
//                                     children: [
//                                       Icon(
//                                         Icons.file_download_outlined,
//                                         color: ColorConstants().mainColor,
//                                         size: 30,
//                                       ),
//                                       SizedBox(
//                                         width: 10,
//                                       ),
//                                       Text(
//                                         "Tải về",
//                                         style: GlobalStyles2.normalStyle
//                                             .copyWith(
//                                                 fontSize: textSize,
//                                                 color:
//                                                     ColorConstants().mainColor),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 InkWell(
//                                   onTap: () {
//                                     _onShareXFileFromAssets(context,
//                                         widget.depositsViewModel!.qrCode);
//                                     // Share.shareFile(_linkReferral);
//                                   },
//                                   child: Row(
//                                     children: [
//                                       Icon(
//                                         Icons.ios_share_rounded,
//                                         color: ColorConstants().mainColor,
//                                         size: 30,
//                                       ),
//                                       SizedBox(
//                                         width: 10,
//                                       ),
//                                       Text(
//                                         "Chia sẻ",
//                                         style: GlobalStyles2.normalStyle
//                                             .copyWith(
//                                                 fontSize: textSize,
//                                                 color:
//                                                     ColorConstants().mainColor),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           )
//                         ],
//                         Container(
//                           margin: EdgeInsets.only(top: 20),
//                           height: 0.5,
//                           width: double.infinity,
//                           color: ColorConstants().mainColor,
//                         ),
//                         SizedBox(
//                           height: 15,
//                         ),
//                         InkWell(
//                             onTap: () {
//                               widget.depositsBloc.add(DepositsEventGetBank(
//                                   accountNo: globals.accountNo, isBVSC: false));
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       BeneficiaryInformationProvider(
//                                     depositMoneyModel: widget.depositMoneyModel,
//                                     // channel: widget.channel,
//                                     subAccountBloc: widget.subAccountBloc,
//                                     depositsBloc: widget.depositsBloc,
//                                     amountController: widget.amountController,
//                                     listBankAccount: widget.listBankAccount,
//                                     listBankDepositItem:
//                                         widget.listBankDepositItem,
//                                     listDepositPurposeItem:
//                                         widget.listDepositPurposeItem!,
//                                     purpose: widget.purpose,
//                                     accountNo: widget.accountNo,
//                                     bankCode: widget.bankCode,
//                                     bankAccountId: widget.bankAccountId,
//                                   ),
//                                 ),
//                               );
//                             },
//                             child: Row(
//                               children: [
//                                 Text(
//                                   "Thông tin thụ hưởng",
//                                   style: GlobalStyles2.normalStyle.copyWith(
//                                       fontSize: appBarSize,
//                                       color: ColorConstants().white1MBKE),
//                                 ),
//                                 Spacer(),
//                                 Icon(
//                                   Icons.chevron_right,
//                                   color: ColorConstants().grey20MBKE,
//                                   size: 30,
//                                 )
//                               ],
//                             )),
//                         Container(
//                           margin: EdgeInsets.only(top: 20),
//                           height: 0.5,
//                           width: double.infinity,
//                           color: ColorConstants().mainColor,
//                         ),
//                         SizedBox(
//                           height: 50,
//                         ),
//                         Row(
//                           children: [
//                             InkWell(
//                               onTap: () {},
//                               child: Text(
//                                 LocaleKeys.instructions_for_advance_payment
//                                         .tr() +
//                                     " ",
//                                 style: GlobalStyles.normalStyle.copyWith(
//                                     decoration: TextDecoration.underline,
//                                     fontSize: 14,
//                                     color: ColorConstants().mainColor),
//                               ),
//                             ),
//                             Icon(
//                               Icons.info_outline,
//                               size: 12,
//                               color: ColorConstants().mainColor,
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     // Spacer(),
//                     // Padding(
//                     //   padding: const EdgeInsets.only(bottom: 25.0),
//                     //   child: Container(
//                     //     margin: EdgeInsets.symmetric(vertical: 10),
//                     //     width: double.infinity,
//                     //     height: 50,
//                     //     decoration: BoxDecoration(
//                     //         borderRadius: BorderRadius.circular(14),
//                     //         color: ColorConstants().mainColor),
//                     //     child: InkWell(
//                     //       borderRadius: BorderRadius.circular(14),
//                     //       onTap: () {},
//                     //       child: Center(
//                     //         child: Text(
//                     //           LocaleKeys.Continue.tr(),
//                     //           style: GlobalStyles.normalStyle.copyWith(
//                     //             fontSize: appBarSize,
//                     //             color: Colors.white,
//                     //           ),
//                     //           textAlign: TextAlign.center,
//                     //         ),
//                     //       ),
//                     //     ),
//                     //   ),
//                     // ),
//                   ],
//                 ),
//               ),
//             )));
//   }

//   Future<void> _saveImage(BuildContext context, Uint8List image) async {
//     String? message = "";
//     final scaffoldMessenger = ScaffoldMessenger.of(context);

//     try {
//       // Download image

//       // Get temporary directory
//       ImageGallerySaver.saveImage(image);
//     } catch (e) {
//       message = 'An error occurred while saving the image';
//     }

//     scaffoldMessenger.showSnackBar(SnackBar(content: Text(message)));
//   }

//   void _onShareXFileFromAssets(BuildContext context, Uint8List image) async {
//     final box = context.findRenderObject() as RenderBox?;

//     final shareResult = await Share.shareXFiles(
//       [
//         XFile.fromData(
//           image,
//           name: 'flutter_logo.png',
//           mimeType: 'image/png',
//         ),
//       ],
//       sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
//     );
//   }

//   num _convertNumAmount() {
//     try {
//       num a = num.parse(widget.amountController.text.replaceAll(",", ""));
//       return a;
//     } catch (e) {
//       return 0;
//     }
//   }

//   _getData(String accountNo, num amount, String bankAccountId, String bankCode,
//       String purpose, String customerName) {
//     widget.depositsBloc.add(DepositsEventGetMoney(
//         accountNo: accountNo,
//         customerName: customerName,
//         amount: amount,
//         content: 0,
//         purpose: purpose,
//         bankCode: bankCode,
//         isBVSC: false,
//         bankAccountId: bankAccountId));
//   }
// }
