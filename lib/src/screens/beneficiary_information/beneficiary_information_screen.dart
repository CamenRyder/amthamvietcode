// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:msvn/main.dart';
// import 'package:msvn/src/widgets/constants.dart';
// import 'package:msvn/src/widgets/pull_down_menu_item.dart';
// import 'package:pull_down_button/pull_down_button.dart';
// import 'package:shared/globals.dart';
// import 'package:shared/modules/bank_account/model/bank_account_model.dart';
// import 'package:shared/modules/deposits/model/bank_account_deposit_model.dart';
// import 'package:shared/modules/deposits/model/bank_model_response.dart';
// import 'package:shared/modules/deposits/model/deposit_money_model.dart';
// import 'package:shared/modules/deposits/model/deposit_purpose_model.dart';
// import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';
// import 'package:shared/globals.dart' as globals;
// import 'model/select_list_item_custom.dart';
// import 'widget/custom_dropdown.dart';
// import 'package:msvn/src/widgets/load_icon.dart';

// class BeneficiaryInformationScreen extends StatefulWidget {
//   SubAccountBloc subAccountBloc;
//   // MethodChannel channel;
//   DepositMoneyModel? depositMoneyModel;
//   DepositsBloc depositsBloc;
//   String purpose;
//   String bankAccountId;
//   String accountNo;
//   String bankCode;
//   TextEditingController amountController;
//   BankDepositResponse? bankResponse;
//   List<SelectedListItem> listSelected;
//   List<BankDepositItem> listBankDepositItem;
//   List<DepositPurposeItem> listDepositPurposeItem;
//   List<BankAccountDepositItem> listBankAccount;
//   BeneficiaryInformationScreen(
//       {super.key,
//       required this.subAccountBloc,
//       // required this.channel,
//       required this.accountNo,
//       required this.purpose,
//       required this.bankCode,
//       required this.bankAccountId,
//       this.depositMoneyModel,
//       required this.depositsBloc,
//       required this.amountController,
//       required this.listSelected,
//       required this.listDepositPurposeItem,
//       required this.listBankDepositItem,
//       required this.listBankAccount,
//       this.bankResponse});

//   @override
//   State<BeneficiaryInformationScreen> createState() =>
//       _BeneficiaryInformationScreenState();
// }

// class _BeneficiaryInformationScreenState
//     extends State<BeneficiaryInformationScreen> {
//   final TextEditingController _cityTextEditingController =
//       TextEditingController();
//   int indexPurpose = 0;
//   int indexBankAccount = -1;
//   int indexList = 0;
//   bool showDetailBank = false;
//   List<BankAccountDepositItem> listBankAccount = [];
//   List<BankAccountDepositItem> filterBankAccount(
//       List<BankAccountDepositItem> list, String bankCode) {
//     print("filterBankAccount bank code: " + bankCode);
//     try {
//       List<BankAccountDepositItem> _list = [];
//       for (int i = 0; i < list.length; i++) {
//         if (list[i].bankCode == bankCode) {
//           _list.add(list[i]);
//         }
//       }
//       return _list;
//     } catch (e) {
//       return [];
//     }
//   }

//   @override
//   void initState() {
//     print("DepositsBankBloc beneficiary_information_screen: " +
//         widget.listBankDepositItem.length.toString());
//     print("bankAccountId: " + widget.bankAccountId);
//     setState(() {
//       for (int j = 0; j < widget.listSelected.length; j++) {
//         print("aaaaa listSelected[j] bankCode: " +
//             widget.listSelected[j].bankCode);
//         print("aaaaa widget bankCode: " + widget.bankCode);
//         if (widget.listSelected[j].bankCode == widget.bankCode) {
//           indexList = j;
//         }
//       }
//       if (widget.listDepositPurposeItem.length != 0) {
//         for (int i = 0; i < widget.listDepositPurposeItem.length; i++) {
//           if (widget.listDepositPurposeItem[i].purposeValue == widget.purpose) {
//             indexPurpose = i;
//           }
//         }
//       }
//       listBankAccount =
//           filterBankAccount(widget.listBankAccount, widget.bankCode);
//       if (listBankAccount.length != 0) {
//         indexBankAccount = 0;
//         for (int i = 0; i < listBankAccount.length; i++) {
//           if (listBankAccount[i].accountNo == widget.bankAccountId) {
//             indexBankAccount = i;
//           }
//         }
//       }
//     });

//     // TODO: implement initState
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<DepositsBloc, DepositsState>(
//       bloc: widget.depositsBloc,
//       listener: (BuildContext context, DepositsState state) {
//         print("DepositsState: " + state.toString());
//         if (state is DepositsGetMoneyDone) {
//           setState(() {
//             // widget.depositMoneyModel = state.depositMoneyModel;
//             // depositsBloc.emit(DepositsInitial());
//           });
//         }
//         if (state is DepositsEventGetBankAccountDone) {
//           setState(() {
//             listBankAccount = filterBankAccount(
//                 state.bankAccountDepositResponse.result!, state.bankCode);
//           });
//           _getData(
//             accountNo,
//             _convertNumAmount(),
//             listBankAccount[indexBankAccount].accountNo!,
//             widget.listDepositPurposeItem[indexPurpose].purposeValue!,
//             listBankAccount[indexBankAccount].bankCode!,
//             globals.customerName,
//           );
//         }
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           leading: Icon(
//             Icons.arrow_back_ios,
//             size: appBarSize,
//             color: ColorConstants().mainColor,
//           ),
//           title: MediaQuery(
//             data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//             child: Text(
//               "Thông tin thụ hưởng",
//               style: GlobalStyles2.normalStyle.copyWith(
//                   fontWeight: FontWeight.w700,
//                   fontSize: appBarSize,
//                   color: ColorConstants().white1MBKE),
//             ),
//           ),
//           centerTitle: true,
//         ),
//         body: MediaQuery(
//           data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//             child: Column(
//               children: [
//                 //icon Nộp tiền vào
//                 Row(
//                   children: [
//                     SvgPicture.asset('assets/images/svg/atm_card_icon.svg',
//                         color: ColorConstants().mainColor),
//                     SizedBox(
//                       width: 15,
//                     ),
//                     Text(
//                       LocaleKeys.deposit_money_in.tr(),
//                       style: GlobalStyles.normalStyle.copyWith(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 14,
//                           color: ColorConstants().mainColor),
//                     ),
//                   ],
//                 ),
//                 //Tiểu khoản
//                 SizedBox(
//                   height: 10,
//                 ),
//                 showSelectSubAccount(),
//                 //Chọn mục đích chuyển tiền
//                 SizedBox(
//                   height: 10,
//                 ),
//                 PurposeOfPayment(),
//                 //Lựa chọn ngân hàng thụ hưởng
//                 SizedBox(
//                   height: 10,
//                 ),

//                 InkWell(
//                   onTap: () {
//                     setState(() {
//                       showDetailBank = !showDetailBank;
//                     });
//                   },
//                   child: Container(
//                     padding: EdgeInsets.only(bottom: 10),
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       border: Border(
//                         bottom: BorderSide(
//                           width: 1,
//                           color: ColorConstants().mainColor,
//                         ),
//                       ),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Text(
//                             widget.listSelected[indexList].bankCode,
//                             maxLines: 2,
//                             style: GlobalStyles2.normalStyle.copyWith(
//                               color: ColorConstants().white1MBKE,
//                               fontWeight: FontWeight.w600,
//                               fontSize: titleSize,
//                             ),
//                           ),
//                         ),
//                         Icon(
//                           Icons.arrow_drop_down_sharp,
//                           size: 30,
//                           color: ColorConstants().white1MBKE,
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//                 if (showDetailBank) ...[
//                   SizedBox(
//                     height: 10,
//                   ),
//                   DetailBank(),
//                   SizedBox(
//                     height: 10,
//                   ),
//                   ShowListBankAccount(),
//                 ],

//                 SizedBox(
//                   height: 10,
//                 ),

//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: ColorConstants().white1MBKE.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Column(
//                           children: [
//                             //ngân hàng
//                             Padding(
//                               padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
//                               child: Row(
//                                 children: [
//                                   Text(
//                                     LocaleKeys.Bank.tr(),
//                                     style: GlobalStyles.normalStyle.copyWith(
//                                         fontSize: 14,
//                                         color: ColorConstants().grey6MBKE),
//                                   ),
//                                   Spacer(),
//                                   Text(
//                                     indexList == -1
//                                         ? ''
//                                         : widget
//                                             .listSelected[indexList].bankCode,
//                                     style: GlobalStyles.normalStyle.copyWith(
//                                         fontSize: 14,
//                                         color: ColorConstants().white1MBKE,
//                                         fontWeight: FontWeight.w400),
//                                   )
//                                 ],
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
//                               child: Row(
//                                 children: [
//                                   Text(
//                                     LocaleKeys.account_No.tr(),
//                                     style: GlobalStyles.normalStyle.copyWith(
//                                         fontSize: 14,
//                                         color: ColorConstants().grey6MBKE),
//                                   ),
//                                   Spacer(),
//                                   Expanded(
//                                     child: Text(
//                                       indexBankAccount == -1
//                                           ? ''
//                                           : listBankAccount[indexBankAccount]
//                                               .accountNo
//                                               .toString(),
//                                       // widget.depositMoneyModel.result!
//                                       //     .beneficialAccountName!,
//                                       textAlign: TextAlign.end,
//                                       maxLines: 3,
//                                       style: GlobalStyles.normalStyle.copyWith(
//                                           fontSize: 14,
//                                           color: ColorConstants().white1MBKE,
//                                           fontWeight: FontWeight.w400),
//                                     ),
//                                   )
//                                   // ShowListBankAccount()
//                                 ],
//                               ),
//                             ),
//                             Padding(
//                               padding:
//                                   const EdgeInsets.fromLTRB(15, 15, 15, 15),
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     LocaleKeys
//                                         .mts_moneytransfer_bank_account_beneficiary
//                                         .tr(),
//                                     style: GlobalStyles.normalStyle.copyWith(
//                                         fontSize: 14,
//                                         color: ColorConstants().grey6MBKE),
//                                   ),
//                                   SizedBox(
//                                     width: 25,
//                                   ),
//                                   Expanded(
//                                     child: Text(
//                                       indexBankAccount == -1
//                                           ? ''
//                                           : listBankAccount[indexBankAccount]
//                                               .bankAccountHolderName
//                                               .toString(),
//                                       // widget.depositMoneyModel.result!
//                                       //     .beneficialAccountName!,
//                                       textAlign: TextAlign.end,
//                                       maxLines: 3,
//                                       style: GlobalStyles.normalStyle.copyWith(
//                                           fontSize: 14,
//                                           color: ColorConstants().white1MBKE,
//                                           fontWeight: FontWeight.w400),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(top: 15),
//                       child: InkWell(
//                         onTap: () {
//                           if (indexList != -1 && indexBankAccount != -1) {
//                             onCopyClipBoard(
//                               LocaleKeys.Bank.tr() +
//                                   ':' +
//                                   widget.listSelected[indexList].bankCode +
//                                   '\n' +
//                                   LocaleKeys.account_Number.tr() +
//                                   ':' +
//                                   listBankAccount[indexBankAccount]
//                                       .accountNo
//                                       .toString() +
//                                   '\n' +
//                                   LocaleKeys
//                                       .mts_moneytransfer_bank_account_beneficiary
//                                       .tr() +
//                                   ':' +
//                                   listBankAccount[indexBankAccount]
//                                       .bankAccountHolderName
//                                       .toString(),
//                               // widget.depositMoneyModel.result!.depositNote!
//                             );
//                           }
//                         },
//                         child: Icon(
//                           Icons.copy_rounded,
//                           color: ColorConstants().mainColor,
//                           size: 25,
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//                 SizedBox(
//                   height: 10,
//                 ),
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: ColorConstants().white1MBKE.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
//                               child: Text(
//                                 LocaleKeys.Remark.tr(),
//                                 style: GlobalStyles.normalStyle.copyWith(
//                                     fontSize: textSize,
//                                     fontWeight: FontWeight.w500,
//                                     color: ColorConstants().white1MBKE),
//                               ),
//                             ),
//                             Padding(
//                               padding:
//                                   const EdgeInsets.fromLTRB(15, 15, 15, 15),
//                               child: Text(
//                                 widget.depositMoneyModel!.result!.depositNote!,
//                                 // widget.depositMoneyModel.result!.depositNote!,
//                                 maxLines: 3,
//                                 overflow: TextOverflow.clip,
//                                 style: GlobalStyles.normalStyle.copyWith(
//                                     fontSize: 14,
//                                     color: ColorConstants().grey6MBKE),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(top: 15),
//                       child: InkWell(
//                         onTap: onCopyClipBoard(
//                           widget.depositMoneyModel!.result!.depositNote!,
//                           // widget.depositMoneyModel.result!.depositNote!
//                         ),
//                         child: Icon(
//                           Icons.copy_rounded,
//                           color: ColorConstants().mainColor,
//                           size: 25,
//                         ),
//                       ),
//                     )
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _getImage(String imageLogo) {
//     try {
//       return Image.network(
//         imageLogo,
//         errorBuilder: (context, e, a) => Center(
//             child: Image.asset(
//           'assets/images/png/no_image.png',
//           height: 45,
//           width: 80,
//         )),
//         height: 45,
//         width: 80,
//       );
//     } catch (e) {
//       return Image.asset(
//         "assets/images/png/no_image.png",
//         height: 45,
//         width: 80,
//       );
//     }
//   }

//   Widget DetailBank() {
//     return SizedBox(
//       height: 50,
//       child: Center(
//         child: ListView.builder(
//           scrollDirection: Axis.horizontal,
//           itemBuilder: (context, index) {
//             return InkWell(
//               onTap: () {
//                 setState(() {
//                   isLoadBankAccount = true;
//                   indexList = index;
//                   _getBankAccount(widget.accountNo,
//                       widget.listBankDepositItem[index].bankCode!);
//                 });
//                 _getData(
//                   accountNo,
//                   _convertNumAmount(),
//                   listBankAccount[indexBankAccount].accountNo!,
//                   widget.listDepositPurposeItem[indexPurpose].purposeValue!,
//                   listBankAccount[indexBankAccount].bankCode!,
//                   globals.customerName,
//                 );
//               },
//               child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(10),
//                     border: indexList == index
//                         ? Border.all(
//                             color: ColorConstants().mainColor,
//                             width: 2,
//                           )
//                         : null,
//                   ),
//                   margin: EdgeInsets.only(right: 10),
//                   child: _getImage(widget.listBankDepositItem[index].logo!)),
//             );
//           },
//           itemCount: widget.listBankDepositItem.length,
//         ),
//       ),
//     );
//   }

//   Widget PurposeOfPayment() {
//     return PullDownButton(
//       widthConfiguration: PullDownMenuWidthConfiguration(double.infinity),
//       onCanceled: () {},
//       itemBuilder: (context) => [
//         for (int i = 0; i < widget.listDepositPurposeItem.length; i++)
//           BuildPullDownMenuItem(
//             // showBorder: i < listsubAccount.length - 1 ? true : false,
//             selected: indexPurpose == i ? true : false,
//             onTap: () async {
//               setState(() {
//                 indexPurpose = i;
//               });
//               _getData(
//                 accountNo,
//                 _convertNumAmount(),
//                 listBankAccount[indexBankAccount].accountNo!,
//                 widget.listDepositPurposeItem[indexPurpose].purposeValue!,
//                 listBankAccount[indexBankAccount].bankCode!,
//                 globals.customerName,
//               );
//             },
//             title: widget.listDepositPurposeItem[i].purposeName!,
//           ),
//       ],
//       position: PullDownMenuPosition.under,
//       buttonBuilder: (context, showMenu) => CupertinoButton(
//         onPressed: () {
//           showMenu();
//         },
//         padding: EdgeInsets.zero,
//         child: Container(
//           padding: EdgeInsets.only(bottom: 10),
//           width: double.infinity,
//           decoration: BoxDecoration(
//             border: Border(
//               bottom: BorderSide(
//                 width: 0.5,
//                 color: ColorConstants().mainColor,
//               ),
//             ),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: Text(
//                   indexPurpose != -1
//                       ? widget.listDepositPurposeItem[indexPurpose].purposeName!
//                       : LocaleKeys.choose_the_purpose_of_money_transfer.tr(),
//                   maxLines: 2,
//                   style: GlobalStyles2.normalStyle.copyWith(
//                     color: ColorConstants().white1MBKE,
//                     fontWeight: FontWeight.w600,
//                     fontSize: titleSize,
//                   ),
//                 ),
//               ),
//               Icon(
//                 Icons.arrow_drop_down_sharp,
//                 size: 30,
//                 color: ColorConstants().white1MBKE,
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   bool isLoadBankAccount = false;
//   Widget ShowListBankAccount() {
//     return MediaQuery(
//       data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//       child: Container(
//         child: isLoadBankAccount
//             ? LoadIcon()
//             : PullDownButton(
//                 widthConfiguration:
//                     PullDownMenuWidthConfiguration(double.infinity),
//                 onCanceled: () {},
//                 itemBuilder: (context) => [
//                   for (int i = 0; i < listBankAccount.length; i++)
//                     BuildPullDownMenuItem(
//                       showBorder: i < listBankAccount.length - 1 ? true : false,
//                       selected: indexBankAccount == i ? true : false,
//                       onTap: () async {
//                         print("object");

//                         // _tabController.index = _tabController.index;
//                         setState(() {
//                           indexBankAccount = i;
//                         });
//                         _getData(
//                           accountNo,
//                           _convertNumAmount(),
//                           listBankAccount[indexBankAccount].accountNo!,
//                           widget.listDepositPurposeItem[indexPurpose]
//                               .purposeValue!,
//                           listBankAccount[indexBankAccount].bankCode!,
//                           globals.customerName,
//                         );
//                         // _getData(
//                         //   listBankAccount[i],
//                         //   _convertNumAmount(),
//                         //   listBankAccount[indexBankAccount].accountNo!,
//                         //   widget.listDepositPurposeItem[indexPurpose]
//                         //       .purposeValue!,
//                         //   listBankAccount[indexBankAccount].bankCode!,
//                         //   globals.customerName,
//                         // );
//                       },
//                       title: listBankAccount[i].bankCode.toString() +
//                           " - " +
//                           listBankAccount[i].bankAccountName.toString(),
//                     ),
//                 ],
//                 position: PullDownMenuPosition.under,
//                 buttonBuilder: (context, showMenu) => CupertinoButton(
//                   onPressed: () {
//                     showMenu();
//                   },
//                   padding: EdgeInsets.zero,
//                   child: Container(
//                     padding: EdgeInsets.only(bottom: 10),
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       border: Border(
//                         bottom: BorderSide(
//                           width: 0.5,
//                           color: ColorConstants().mainColor,
//                         ),
//                       ),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           indexBankAccount == -1
//                               ? ''
//                               : listBankAccount[indexBankAccount]
//                                       .bankCode
//                                       .toString() +
//                                   " - " +
//                                   listBankAccount[indexBankAccount]
//                                       .bankAccountName
//                                       .toString(),
//                           style: GlobalStyles2.normalStyle.copyWith(
//                             color: ColorConstants().white1MBKE,
//                             fontWeight: FontWeight.w600,
//                             fontSize: titleSize,
//                           ),
//                         ),
//                         Icon(
//                           Icons.arrow_drop_down_sharp,
//                           size: 30,
//                           color: ColorConstants().white1MBKE,
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//       ),
//     );
//   }

//   onCopyClipBoard(String text) {
//     Clipboard.setData(ClipboardData(text: text));
//     print("copy: " + text);
//     // copied successfully
//   }

//   List<String> listsubAccount = [];
//   Widget showSelectSubAccount() {
//     return MediaQuery(
//       data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//       child: Container(
//         child: BlocBuilder<SubAccountBloc, SubAccountState>(
//           bloc: widget.subAccountBloc,
//           builder: (context, state) {
//             print("SubAccountState: " + widget.subAccountBloc.state.toString());
//             if (state is SubAccount) {
//               listsubAccount = state.subAccount;

//               return PullDownButton(
//                 widthConfiguration:
//                     PullDownMenuWidthConfiguration(double.infinity),
//                 onCanceled: () {},
//                 itemBuilder: (context) => [
//                   for (int i = 0; i < listsubAccount.length; i++)
//                     BuildPullDownMenuItem(
//                       showBorder: i < listsubAccount.length - 1 ? true : false,
//                       selected:
//                           listsubAccount[i].trim() == globals.accountNo.trim()
//                               ? true
//                               : false,
//                       onTap: () async {
//                         print("object");
//                         // widget.channel.invokeMethod<void>(
//                         // "changeAccount", listsubAccount[i]);
//                         // _tabController.index = _tabController.index;
//                         setState(() {
//                           print("listsubAccount: " + listsubAccount[i].trim());
//                           accountNo = listsubAccount[i].trim();
//                           print("accountNo: " + accountNo);
//                         });
//                         _getData(
//                           accountNo,
//                           _convertNumAmount(),
//                           listBankAccount[indexBankAccount].accountNo!,
//                           widget.listDepositPurposeItem[indexPurpose]
//                               .purposeValue!,
//                           listBankAccount[indexBankAccount].bankCode!,
//                           globals.customerName,
//                         );
//                       },
//                       title: listsubAccount[i],
//                     ),
//                 ],
//                 position: PullDownMenuPosition.under,
//                 buttonBuilder: (context, showMenu) => CupertinoButton(
//                   onPressed: () {
//                     showMenu();
//                   },
//                   padding: EdgeInsets.zero,
//                   child: Container(
//                     padding: EdgeInsets.only(bottom: 10),
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       border: Border(
//                         bottom: BorderSide(
//                           width: 0.5,
//                           color: ColorConstants().mainColor,
//                         ),
//                       ),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           LocaleKeys.mts_account_no_title.tr() +
//                               " " +
//                               accountNo,
//                           style: GlobalStyles2.normalStyle.copyWith(
//                             color: ColorConstants().white1MBKE,
//                             fontWeight: FontWeight.w600,
//                             fontSize: titleSize,
//                           ),
//                         ),
//                         Icon(
//                           Icons.arrow_drop_down_sharp,
//                           size: 30,
//                           color: ColorConstants().white1MBKE,
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             } else {
//               return Container();
//             }
//           },
//         ),
//       ),
//     );
//   }

//   num _convertNumAmount() {
//     try {
//       num a = num.parse(widget.amountController.text.replaceAll(",", ''));
//       return a;
//     } catch (e) {
//       return 0;
//     }
//   }

//   _getBankAccount(String accountNo, String bankCode) {
//     setState(() {
//       indexBankAccount = 0;
//     });
//     widget.depositsBloc.add(DepositsEventGetBankAccount(
//         accountNo: accountNo, bankCode: bankCode, isBVSC: false));
//   }

//   _getData(String accountNo, num amount, String bankAccountId, String purpose,
//       String bankCode, String customerName) {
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
 
// /// This is common class for 'REGISTER' elevated button.
 