// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// import 'package:msvn/main.dart';
// import 'package:msvn/src/screens/beneficiary_information/model/select_list_item_custom.dart';
// import 'package:shared/globals.dart' as globals;
// import 'package:shared/modules/deposits/model/bank_account_deposit_model.dart';
// import 'package:shared/modules/deposits/model/bank_model_response.dart';
// import 'package:shared/modules/deposits/model/deposit_money_model.dart';
// import 'package:shared/modules/deposits/model/deposit_purpose_model.dart';
// import 'beneficiary_information_screen.dart';

// class BeneficiaryInformationProvider extends StatefulWidget {
//   DepositMoneyModel? depositMoneyModel;
//   // MethodChannel channel;
//   SubAccountBloc subAccountBloc;
//   DepositsBloc depositsBloc;
//   String purpose;
//   String bankAccountId;
//   String accountNo;
//   String bankCode;
//   TextEditingController amountController;
//   List<BankDepositItem> listBankDepositItem;
//   List<DepositPurposeItem> listDepositPurposeItem;
//   List<BankAccountDepositItem> listBankAccount;
//   BeneficiaryInformationProvider(
//       {super.key,
//       this.depositMoneyModel,
//       // required this.channel,
//       required this.subAccountBloc,
//       required this.depositsBloc,
//       required this.purpose,
//       required this.accountNo,
//       required this.bankCode,
//       required this.bankAccountId,
//       required this.amountController,
//       required this.listBankDepositItem,
//       required this.listDepositPurposeItem,
//       required this.listBankAccount});

//   @override
//   State<BeneficiaryInformationProvider> createState() =>
//       _BeneficiaryInformationProviderState();
// }

// class _BeneficiaryInformationProviderState
//     extends State<BeneficiaryInformationProvider> {
//   DepositsBloc getPurposeBloc = DepositsController().depositsBloc;
//   DepositsBloc getBankAccountBloc = DepositsController().depositsBloc;
//   List<SelectedListItem> listSelected = [];
//   String accountNo = "";
//   List<SelectedListItem> convertDataView(
//       List<BankDepositItem> listBankDepositItem) {
//     // SelectedListItem()
//     List<SelectedListItem> _listSelected = [];
//     try {
//       for (int i = 0; i < listBankDepositItem.length; i++) {
//         _listSelected.add(SelectedListItem(
//           name: listBankDepositItem[i].bankName!,
//           nameAbbreviations: listBankDepositItem[i].shortBankName!,
//           imageLogo: listBankDepositItem![i].logo!,
//           bankCode: listBankDepositItem[i].bankCode!,
//         ));
//       }
//       return _listSelected;
//     } catch (e) {
//       return _listSelected = [];
//     }
//   }

//   @override
//   void initState() {
//     // TODO: implement initState

//     print("DepositsBankBloc beneficiary_information_provider: " +
//         widget.listBankDepositItem.length.toString());
//     setState(() {
//       listSelected = convertDataView(widget.listBankDepositItem);
//     });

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
//           // setState(() {
//           //   listBankAccount = filterBankAccount(
//           //       state.bankAccountDepositResponse, state.bankCode);
//           // });
//         }
//       },
//       child: BeneficiaryInformationScreen(
//         bankCode: widget.bankCode,
//         subAccountBloc: widget.subAccountBloc,
//         // channel: widget.channel,
//         depositMoneyModel: widget.depositMoneyModel,
//         depositsBloc: widget.depositsBloc,
//         amountController: widget.amountController,
//         listSelected: listSelected,
//         listDepositPurposeItem: widget.listDepositPurposeItem,
//         listBankAccount: widget.listBankAccount,
//         listBankDepositItem: widget.listBankDepositItem,
//         accountNo: widget.accountNo,
//         purpose: widget.purpose,
//         bankAccountId: widget.bankAccountId,
//       ),
//     );
//   }
// }
