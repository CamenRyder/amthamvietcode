// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:msvn/src/widgets/constants.dart';
// import 'package:shared/globals.dart' as globals;
// import 'package:msvn/main.dart';
// import 'package:msvn/src/screens/deposits/deposits_screen.dart';
// import 'package:shared/modules/deposits/model/bank_account_deposit_model.dart';
// import 'package:shared/modules/deposits/model/bank_model_response.dart';
// import 'package:shared/modules/deposits/model/deposit_money_model.dart';
// import 'package:shared/modules/deposits/model/deposit_money_transfer_history_model.dart';
// import 'package:shared/modules/language/bloc/language/language_bloc_public.dart';
// import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';

// import 'model/deposit_view_model.dart';
// import 'model/deposits_history_view_model.dart';

// class DepositsProvider extends StatefulWidget {
//   bool isIpad;
//   DepositsProvider({super.key, required this.isIpad});

//   @override
//   State<DepositsProvider> createState() => _DepositsProviderState();
// }

// class _DepositsProviderState extends State<DepositsProvider>
//     with TickerProviderStateMixin {
//   late DepositsBloc depositsBloc;
//   BankAccountBloc bankAccountBloc = BankAccountController().bankAccountBloc;
//   late TabController tabController;
//   num status = -3;
//   late LanguageBloc languageBloc;
//   SubAccountBloc subAccountBloc = SubAccountBloc();
//   // late MethodChannel _channel;
//   TextEditingController amountController = new TextEditingController();
//   String minValue = "";
//   String maxValue = "";

//   DateTime beginDate = DateTime(
//       DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
//   DateTime endDate = DateTime.now();
//   List<DepositsHistoryViewModel> listDepositsHistoryViewModel = [];
//   DepositHistoryResponse? historyResponse;
//   void getAccount(String langId, String session, String accountNo,
//       String customerId, String otpType, String linkURL) {
//     setState(() {
//       globals.accountNo = accountNo;
//       globals.sessionID = session;
//       globals.customerId = customerId;
//       globals.langId = langId;
//       globals.linkURL = linkURL;
//       globals.otpType = otpType;
//       globals.statusIDeposit = -2;
//       globals.indexDateIDeposit = -1;
//       globals.sendMoney = "";
//       globals.fromDate = DateTime(
//           DateTime.now().year, DateTime.now().month, DateTime.now().day - 365);
//       globals.toDate = DateTime.now();
//     });
//   }

//   DepositMoneyModel? depositMoneyModel;
//   @override
//   DepositsBankBloc depositsBankBloc = DepositsController().depositsBankBloc;
//   DepositsPurposeBloc depositsPurposeBloc =
//       DepositsController().depositsPurposeBloc;

//   String bankAccountId = "";
//   String accountNo = globals.accountNo;
//   String purpose = "DEPOSIT";
//   String bankCode = "";
//   num amount = 0;

//   void initState() {
//     bankAccountBloc.add(SubBankAccount(accountNo: globals.accountNo));
//     // TODO: implement initState
//     depositsBloc = DepositsController().depositsBloc;
//     tabController = TabController(initialIndex: 0, length: 2, vsync: this);
//     super.initState();

//     // _channel = const MethodChannel('multiple-flutters');
//     // _channel = const MethodChannel('multiple-flutters');

//     languageBloc = LanguageBlocController().languageBloc;

//     tabController.addListener(() {
//       if (tabController.index == 0) {
//         // _getData(
//         //   globals.accountNo,
//         //   _convertNumAmount(),
//         //   bankAccountId,
//         //   purpose,
//         //   globals.customerName,
//         // );
//       } else {
//         _getDataHistory(minValue, maxValue, convertDateTimetoString(beginDate),
//             convertDateTimetoString(endDate));
//       }
//     });
//     subAccountBloc.add(GetListSubAccount());
//     depositsBankBloc.add(
//         DepositsBankEventGetBank(accountNo: globals.accountNo, isBVSC: false));
//     depositsPurposeBloc.add(DepositsPurposeEventGetDepositPurpose(
//         accountNo: globals.accountNo, isBVSC: false));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<DepositsPurposeBloc, DepositsPurposeState>(
//       bloc: depositsPurposeBloc,
//       builder: (context, state2) {
//         if (state2 is DepositsPurposeDone) {
//           print("DepositsState2: " + state2.toString());
//           return BlocBuilder<DepositsBankBloc, DepositsBankState>(
//             bloc: depositsBankBloc,
//             builder: (context, state1) {
//               print("DepositsBankBloc: " + state1.toString());

//               if (state1 is DepositsBankGetBankDone) {
//                 print("DepositsBankBloc: " +
//                     state1.bankResponse.result!.length.toString());
//                 return BlocListener<DepositsBloc, DepositsState>(
//                   bloc: depositsBloc,
//                   listener: (BuildContext context, DepositsState state) {
//                     print("DepositsState: " + state.toString());
//                     if (state is DepositsGetMoneyDone) {
//                       print("DepositsGetMoneyDone bankAccountId: " +
//                           state.bankAccountId);
//                       print("DepositsGetMoneyDone purpose: " + state.purpose);
//                       print("DepositsGetMoneyDone amount: " +
//                           state.amount.toString());
//                       print("DepositsGetMoneyDone bankCode: " +
//                           state.bankCode.toString());
//                       print("DepositsGetMoneyDone accountNo: " +
//                           state.accountNo.toString());
//                       setState(() {
//                         bankAccountId = state.bankAccountId;
//                         purpose = state.purpose;
//                         amount = state.amount;
//                         accountNo = state.accountNo;
//                         bankCode = state.bankCode;
//                         depositMoneyModel = state.depositMoneyModel;
//                         depositsBloc.emit(DepositsInitial());
//                       });
//                     }
//                     if (state is DepositsEventGetHistoryDone) {
//                       setState(() {
//                         minValue = state.minValue;
//                         maxValue = state.maxValue;
//                         beginDate = convertStringtoDateTime(state.beginDate)!;
//                         endDate = convertStringtoDateTime(state.endDate)!;
//                         historyResponse = state.depositHistoryResponse;
//                         status = state.type;
//                         listDepositsHistoryViewModel =
//                             _getListDepositsHistoryViewModel(
//                                 state.depositHistoryResponse);
//                       });
//                     }
//                   },
//                   child: DepositsScreen(
//                     accountNo: accountNo,
//                     isIpad: widget.isIpad,
//                     depositsBloc: depositsBloc,
//                     tabController: tabController,
//                     // channel: _channel,
//                     status: status,
//                     subAccountBloc: subAccountBloc,
//                     bankCode: bankCode,
//                     depositsViewModel:
//                         _getDataDepositsViewModel(depositMoneyModel),
//                     listDepositPurposeItem:
//                         state2.depositPurposeResponse.result!,
//                     amountController: amountController,
//                     minValue: minValue,
//                     maxValue: maxValue,
//                     beginDate: beginDate,
//                     endDate: endDate,
//                     purpose: purpose,
//                     listDepositsHistoryViewModel: listDepositsHistoryViewModel,
//                     historyResponse: historyResponse,
//                     depositMoneyModel: depositMoneyModel,
//                     listBankDepositItem: state1.bankResponse.result!,
//                     bankAccountId: bankAccountId,
//                   ),
//                 );
//               } else
//                 return Container();
//             },
//           );
//         }
//         return Container();
//       },
//     );
//   }

//   DepositsViewModel? _getDataDepositsViewModel(
//       DepositMoneyModel? depositMoneyModel) {
//     try {
//       return DepositsViewModel(
//           qrCode: Base64Decoder().convert(depositMoneyModel!.result!.qRImage!));
//     } catch (e) {
//       return null;
//     }
//   }

//   List<DepositsHistoryViewModel> _getListDepositsHistoryViewModel(
//       DepositHistoryResponse response) {
//     List<DepositsHistoryViewModel> _list = [];
//     for (int i = 0; i < response.result!.itemDeposit!.length; i++) {
//       try {
//         _list.add(DepositsHistoryViewModel(
//             id: i,
//             text: response.result!.itemDeposit![i].depositName ?? "",
//             price: response.result!.itemDeposit![i].amount ?? 0,
//             date: convertStringtoDateTimeBVSCV2(
//                 response.result!.itemDeposit![i].depositDate.toString())!,
//             status: response.result!.itemDeposit![i].description ?? ""));
//       } catch (e) {
//         print(i.toString() +
//             " : " +
//             response.result!.itemDeposit![i].depositDate.toString());
//       }
//     }
//     return _list;
//   }

//   num _convertNumAmount() {
//     try {
//       num a = num.parse(amountController.text.replaceAll(",", ""));
//       return a;
//     } catch (e) {
//       return 0;
//     }
//   }

//   _getData(String accountNo, num amount, String bankAccountId, String purpose,
//       String customerName) {
//     depositsBloc.add(DepositsEventGetMoney(
//         accountNo: accountNo,
//         customerName: customerName,
//         amount: amount,
//         content: 0,
//         purpose: purpose,
//         bankCode: "BVB",
//         isBVSC: false,
//         bankAccountId: bankAccountId));
//   }

//   _getDataHistory(
//       String minValue, String maxValue, String beginDate, String endDate) {
//     depositsBloc.add(DepositsEventGetHistory(
//         accountNo: globals.accountNo,
//         sessionId: globals.sessionID,
//         customerId: globals.customerId,
//         customerName: globals.customerName,
//         minValue: minValue,
//         maxValue: maxValue,
//         beginDate: beginDate,
//         type: status,
//         endDate: endDate,
//         isBVSC: false));
//   }
// }
