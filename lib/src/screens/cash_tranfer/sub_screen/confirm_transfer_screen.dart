import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/cash_tranfer/widget/authentication_dialog.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_close.dart';
import 'package:msvn/src/widgets/error_alert.dart';

class ConfirmTransferScreen extends StatefulWidget {
  String customerName;
  String cardID;
  String senderAccountNo;
  String accountType;
  String receiverName;
  String receiverAccount;
  int amount;
  String remark;
  String receiverBankName;
  String bankName;
  String province;
  int transferType;
  bool checkPaymentType;


  ConfirmTransferScreen({
    required this.customerName,
    required this.cardID,
    required this.senderAccountNo,
    required this.accountType,
    required this.receiverName,
    required this.receiverAccount,
    required this.amount,
    required this.remark,
    required this.receiverBankName,
    required this.bankName,
    required this.province,
    required this.transferType,
    required this.checkPaymentType
  });

  @override
  State<ConfirmTransferScreen> createState() => _ConfirmTransferScreenState();
}

class _ConfirmTransferScreenState extends State<ConfirmTransferScreen> {
  late MoneyTransferConfirmBloc moneyTransferConfirmBloc;

  @override
  void initState() {
    moneyTransferConfirmBloc = MoneyTransferController().moneyTransferConfirmBloc;
    moneyTransferConfirmBloc.emit(MoneyTransferConfirmInitial());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AutoSizeText(
          LocaleKeys.Confirm.tr(),
          style: GlobalStyles.boldStyle.copyWith(
            color: ColorConstants().white1MBKE,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(15.0, 0, 15.0, 0),
        child: ListView(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: AutoSizeText(
                      LocaleKeys.mts_moneytransfer_sender.tr(),
                      minFontSize: 14,
                      maxFontSize: 18,
                      style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().yellow2MBKE,
                      ),
                    ),
            ),
            const SizedBox(
              height: 15,
            ),
            _sender(),
             const SizedBox(
              height: 15,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: AutoSizeText(
                      LocaleKeys.mts_moneytransfer_bank_account_beneficiary.tr(),
                      minFontSize: 14,
                      maxFontSize: 18,
                      style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().yellow2MBKE,
                      ),
                    ),
            ),
            const SizedBox(
              height: 30,
            ),
            _beneficiary(),
            const SizedBox(
              height: 15,
            ),
            _initValidate(),
          ],
        ),
      ),
    );
  }

  _sender() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).shadowColor,
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                                LocaleKeys.fullName.tr(),
                                minFontSize: 14,
                                maxFontSize: 18,
                                style: GlobalStyles.boldStyle
                                    .copyWith(color: ColorConstants().grey1MBKE),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.customerName,
                                  minFontSize: 14,
                                  maxFontSize: 18,
                                  textAlign: TextAlign.end,
                                  style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().white1MBKE,
                                  ),
                                ),
                              ),
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                                LocaleKeys.mts_moneytransfer_id_card_pass.tr(),
                                minFontSize: 14,
                                maxFontSize: 18,
                                style: GlobalStyles.boldStyle
                                    .copyWith(color: ColorConstants().grey1MBKE),
                              ),
                              Center(
                                child: AutoSizeText(
                                  widget.cardID,
                                  minFontSize: 14,
                                  maxFontSize: 18,
                                  textAlign: TextAlign.end,
                                  style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().white1MBKE,
                                  ),
                                ),
                              ),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                                LocaleKeys.account_No.tr(),
                                minFontSize: 14,
                                maxFontSize: 18,
                                style: GlobalStyles.boldStyle
                                    .copyWith(color: ColorConstants().grey1MBKE),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.senderAccountNo,
                                  minFontSize: 14,
                                  maxFontSize: 18,
                                  textAlign: TextAlign.end,
                                  style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().white1MBKE,
                                  ),
                                ),
                              ),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                                LocaleKeys.mts_moneytransfer_to.tr(),
                                minFontSize: 14,
                                maxFontSize: 18,
                                style: GlobalStyles.boldStyle
                                    .copyWith(color: ColorConstants().grey1MBKE),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.accountType,
                                  minFontSize: 14,
                                  maxFontSize: 18,
                                  textAlign: TextAlign.end,
                                  style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().white1MBKE,
                                  ),
                                ),
                              ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  _beneficiary() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).shadowColor,
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                                LocaleKeys.mts_beneficiary_name.tr(),
                                minFontSize: 14,
                                maxFontSize: 18,
                                style: GlobalStyles.boldStyle
                                    .copyWith(color: ColorConstants().grey1MBKE),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.receiverBankName,
                                  minFontSize: 14,
                                  maxFontSize: 18,
                                  textAlign: TextAlign.end,
                                  style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().white1MBKE,
                                  ),
                                ),
                              ),
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                                LocaleKeys.mts_beneficiary.tr(),
                                minFontSize: 14,
                                maxFontSize: 18,
                                style: GlobalStyles.boldStyle
                                    .copyWith(color: ColorConstants().grey1MBKE),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.receiverAccount ?? "-",
                                  textAlign: TextAlign.end,
                                  minFontSize: 14,
                                  maxFontSize: 18,
                                  style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().white1MBKE,
                                  ),
                                ),
                              ),
              ],
            ),
            widget.checkPaymentType != true ? Container(
              padding: EdgeInsets.only(top: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AutoSizeText(
                    LocaleKeys.bank_name.tr(),
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  ),
                  Expanded(
                    child: AutoSizeText(
                      widget.bankName,
                      textAlign: TextAlign.end,
                      minFontSize: 14,
                      maxFontSize: 18,
                      style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                      ),
                    ),
                  ),
                ],
              ),
            )
            : SizedBox(),
            widget.checkPaymentType != true ? Container(
              padding: EdgeInsets.only(top: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AutoSizeText(
                    LocaleKeys.contactAddress.tr(),
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  ),
                  Expanded(
                    child: AutoSizeText(
                      widget.province,
                      textAlign: TextAlign.end,
                      minFontSize: 14,
                      maxFontSize: 18,
                      style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                      ),
                    ),
                  ),
                ],
              ),
            )
            : SizedBox(),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                                LocaleKeys.mts_moneytransfer_amount_transfer.tr(),
                                minFontSize: 14,
                                maxFontSize: 18,
                                style: GlobalStyles.boldStyle
                                    .copyWith(color: ColorConstants().grey1MBKE),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.amount.convertDoubleNumber(),
                                  minFontSize: 14,
                                  maxFontSize: 18,
                                  textAlign: TextAlign.end,
                                  style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().white1MBKE,
                                  ),
                                ),
                              ),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                                LocaleKeys.mts_moneytransfer_content.tr(),
                                minFontSize: 14,
                                maxFontSize: 18,
                                style: GlobalStyles.boldStyle
                                    .copyWith(color: ColorConstants().grey1MBKE),
                              ),
                              Expanded(
                                child: AutoSizeText(
                                  widget.remark,
                                  minFontSize: 14,
                                  maxFontSize: 18,
                                  textAlign: TextAlign.end,
                                  style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().white1MBKE,
                                  ),
                                ),
                              ),
              ],
            )
          ],
        ),
      ),
    );
  }

  _initValidate() {
    return BlocListener<MoneyTransferConfirmBloc, MoneyTransferConfirmState>(
      bloc: moneyTransferConfirmBloc,
      listener: (BuildContext context, MoneyTransferConfirmState state) {
        if (state is MoneyTransferConfirmDone) {
          Navigator.pop(context);
          Navigator.pop(context);
          dialogConfirm(LocaleKeys.mts_string_cash_transfer_success.tr());
        } else if (state is MoneyTransferConfirmError) {
          showDialog(
            context: context,
            builder: (context) => ErrorAlert(
              title: LocaleKeys.ECS016.tr(),
            ),
          );
          moneyTransferConfirmBloc.emit(MoneyTransferConfirmInitial());
        }
      },
      child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    //Confirm Authen
                    showDialogAuthenPin(
                      context,
                      (pin, saveAcceptCode) {
                        // print("MoneyTransferConfirm - pin: $pin - saveAcceptCode: $saveAcceptCode");
                        if (widget.checkPaymentType) {
                          moneyTransferConfirmBloc.add(MoneyTransferConfirm(
                          accountNo: widget.senderAccountNo,
                          amount: widget.amount,
                          amountType: 0,
                          bankAccount: "",
                          bankName: "",
                          branchBankName: "",
                          feeAmount: 0.0,
                          feeType: 0,
                          identityCard: "",
                          pinCode: pin,
                          receiverAccount: widget.receiverAccount,
                          receiverName: widget.receiverBankName,
                          remark: widget.remark,
                          senderAccountNo: widget.senderAccountNo,
                          transferOnline: 0,
                          transferType: widget.transferType,
                          savePin: saveAcceptCode
                        ));
                        } else {
                          moneyTransferConfirmBloc.add(MoneyTransferConfirm(
                          accountNo: widget.senderAccountNo,
                          amount: widget.amount,
                          amountType: 0,
                          bankAccount: widget.receiverAccount,
                          bankName: widget.bankName,
                          branchBankName: widget.province,
                          feeAmount: 0.0,
                          feeType: 0,
                          identityCard: "",
                          pinCode: pin,
                          receiverAccount: widget.receiverAccount,
                          receiverName: widget.receiverBankName,
                          remark: widget.remark,
                          senderAccountNo: widget.senderAccountNo,
                          transferOnline: 0,
                          transferType: widget.transferType,
                          savePin: saveAcceptCode
                        ));
                        }
                      },
                    );
                  },
                  child: Container(
                      padding: EdgeInsets.all(10),
                      child: Center(
                        child: Text(
                          LocaleKeys.Confirm.tr(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().black1MBKE, fontSize: 16),
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: ColorConstants().yellow2MBKE,
                        borderRadius: BorderRadius.circular(5),
                      ),
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                      padding: EdgeInsets.all(10),
                      child: Center(
                        child: Text(
                          LocaleKeys.Cancel.tr(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().yellow2MBKE, fontSize: 16),
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: ColorConstants().black5MBKE,
                        borderRadius: BorderRadius.circular(5),
                      ),
                  ),
                ),
              ],
            ),
    );
  }

  dialogConfirm(String text) {
    return dialogNotification(
        context,
        LocaleKeys.notification.tr(),
        Container(
          padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
          height: 40,
          child: Center(
              child: Text(
            text,
            textAlign: TextAlign.center,
            style: GlobalStyles.normalStyle.copyWith(
              color: ColorConstants().grey6MBKE,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          )),
        ),
        null, true);
  }
}