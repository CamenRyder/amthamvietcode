import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/enums/money_transfer.dart';
import 'package:msvn/src/screens/cash_tranfer/sub_screen/confirm_transfer_screen.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/change_bank_account.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/bank_account/bloc/sub_bank_account/bank_account_bloc_public.dart';
import 'package:shared/modules/money_transfer/bloc/transfer/money_transfer_bloc_public.dart';
import 'package:shared/modules/user_information/bloc/user_information/user_information_bloc_public.dart';

class MoneyTransferScreen extends StatefulWidget {
  BankAccountBloc bankAccountBloc;
  UserInformationBloc userInformationBloc;
  MoneyTransferBloc moneyTransferBloc;
  MoneyTransferScreen(
      {required this.moneyTransferBloc,
      required this.bankAccountBloc,
      required this.userInformationBloc});

  @override
  State<MoneyTransferScreen> createState() => _MoneyTransferScreenState();
}

List<String> listSwapAccount = [];
String? beneficiary;
String? bankName;
String? sender;
String? mtsCustomerName;
String? mtsCardID;
String? mtsProvince;
String? withDrawable;
String? moneyTransfer;
int selectPaymentType = 0;
String? inputRemark;
int? inputAmount;
int? minMoneyTransfer;
int? maxMoneyTransfer;

class _MoneyTransferScreenState extends State<MoneyTransferScreen> {
  late MoneyTransferConfigBloc moneyTransferConfigBloc;
  List<PullDownMenuItem> listPaymentType = [];
  static int lengthMoneyTransfer = 13;
  static int transferTypeBooking = 2; // type TRANSFER_TYPE_BOOKING_BEFOR
  List subPaymentType = [transferTypeBooking];
  String? txtAccountType;
  late int indexSelect;
  late String accountNo;
  late String beneficiaryAccountNo;
  String? bankAccountNo;
  bool checkPaymentType = true;// True: type = 3; False: type = 2
  bool iShow = false;
  bool _disable = false;
  bool spaceBetween = false;

  TextEditingController textEditingController = new TextEditingController();

  TextEditingController noteEditingController = new TextEditingController();

  @override
  void initState() {
    for (int i = 0; i < subAccoutList.length; i++) {
      listSwapAccount.add(subAccoutList[i].accountNo!);
      if (subAccoutList[i].accountNo == selectAccout) {
        setState(() {
          indexSelect = i;
          accountNo = subAccoutList[indexSelect].accountNo!;
        });
      } else {
        setState(() {
          indexSelect = 0;
          accountNo = subAccoutList[indexSelect].accountNo!;
        });
      }
    }
    widget.userInformationBloc
        .add(UserInformationGetCustomer(accountNo: accountNo));
    widget.moneyTransferBloc.emit(MoneyTransferInitial());
    widget.moneyTransferBloc.add(MoneyTransfer(accountNo: accountNo));
    moneyTransferConfigBloc = MoneyTransferController().moneyTransferConfigBloc;
    moneyTransferConfigBloc.add(MoneyTransferConfig(accountNo: accountNo));
    super.initState();
  }

  void initPaymentType({required accType, required paymentType}) {
    setState(() {
      MoneyTransferRule mtsListPaymentType =
          processMoneyTransfer(accType, paymentType);
      txtAccountType = mtsListPaymentType.txtAccountType;
      subPaymentType.clear();
      mtsListPaymentType.transferType!.forEach((element) {
        subPaymentType.add(element);
      });
    });
    getListPaymentType();
    swapAccount();
  }

  void swapAccount() {
    if (subPaymentType[selectPaymentType] == transferTypeBooking) {
      // type TRANSFER_TYPE_BOOKING_BEFOR
      setState(() {
        checkPaymentType = false;
        widget.bankAccountBloc.add(SubBankAccount(accountNo: accountNo));
      });
    } else {
      // type TRANSFER_TYPE_INTERNAL - TRANSFER_TYPE_INTERNAL_CASHMARGIN
      setState(() {
        checkPaymentType = true;
        widget.bankAccountBloc.emit(BankAccountDisableDone());
      });
      if (listSwapAccount.length > 1) {
        if (accountNo == listSwapAccount[0]) {
          setState(() {
            final temp = listSwapAccount[0];
            listSwapAccount[0] = listSwapAccount[1];
            listSwapAccount[1] = temp;
          });
        }
      }
    }
  }

  bool _disableConfirm() {
    if (textEditingController.text.length > lengthMoneyTransfer || textEditingController.text == "0") {
      showDialog(
        context: context,
        builder: (context) => ErrorAlert(
          title: LocaleKeys.ECI301.tr(),
      ));
      return false;
    } else {
      setState(() {
        if (textEditingController.text.isEmpty) {
          inputAmount = null;
        } else {
          inputAmount = int.parse(textEditingController.text);
        }
      });

      if (inputAmount == null) {
          showDialog(
              context: context,
              builder: (context) => ErrorAlert(
                    title: LocaleKeys.ECI246.tr(),
                  ));
          return false;
      }else {
        if (inputAmount! > minMoneyTransfer! && inputAmount! < maxMoneyTransfer!) {
          return true;
        } else {
          showDialog(
              context: context,
              builder: (context) => ErrorAlert(
                    title: LocaleKeys.ECI301.tr(),
                  ));
          return false;
        }
      }
    }
  }

  getListPaymentType() {
    listPaymentType = [];
    for (int i = 0; i < subPaymentType.length; i++) {
      listPaymentType.add(
        PullDownMenuItem.selectable(
          title: getTextMoneyTransfer(subPaymentType[i]),
          selected: selectPaymentType == i ? true : false,
          onTap: () {
            listPaymentType.clear();

            setState(() {
              selectPaymentType = i;
            });
            setState(() {
              iShow = !iShow;
            });
            getListPaymentType();
            swapAccount();
          },
          // iconWidget: Text(getTextMoneyTransfer(subPaymentType[i]))
        ),
      );
    }
  }

  _widgetPaymentType() {
    return Container(
        height: 35,
        padding: EdgeInsets.only(left: 5.0),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(
              width: 0.5,
              color: ColorConstants.grey1MBKED,
            )),
        child: subPaymentType != 0
            ? PullDownButton(
                onCanceled: _disable == true
                    ? null
                    : () {
                        setState(() {
                          iShow = !iShow;
                        });
                      },
                itemBuilder: (context) => listPaymentType,
                position: PullDownMenuPosition.automatic,
                buttonBuilder: (context, showMenu) => CupertinoButton(
                  onPressed: _disable == true
                      ? null
                      : () {
                          showMenu();
                          setState(() {
                            iShow = !iShow;
                          });
                        },
                  padding: EdgeInsets.zero,
                  child: Center(
                    child: Row(
                      children: [
                        AutoSizeText(
                          getTextMoneyTransfer(
                              subPaymentType[selectPaymentType]),
                          maxFontSize: 14,
                          minFontSize: 12,
                          style: GlobalStyles.normalStyle
                              .copyWith(color: Colors.yellow),
                        ),
                        if (spaceBetween == true) ...[
                          Spacer(),
                        ],
                        if (iShow == true) ...[
                          Icon(Icons.keyboard_arrow_right,
                              color: ColorConstants().white1MBKE)
                        ] else ...[
                          Icon(Icons.keyboard_arrow_down,
                              color: ColorConstants().white1MBKE)
                        ]
                      ],
                    ),
                  ),
                ),
              )
            : Center(
                child: CircularProgressIndicator(
                  color: ColorConstants().yellow2MBKE,
                ),
              ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(15.0, 0, 15.0, 0),
        child: ListView(
          // physics: NeverScrollableScrollPhysics(),
          children: [
            AutoSizeText(
              LocaleKeys.mts_moneytransfer_sender.tr(),
              minFontSize: 14,
              maxFontSize: 18,
              style: GlobalStyles.boldStyle.copyWith(
                color: ColorConstants().yellow2MBKE,
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            _sender(),
            const SizedBox(
              height: 15,
            ),
            AutoSizeText(
              LocaleKeys.mts_moneytransfer_bank_account_beneficiary.tr(),
              minFontSize: 14,
              maxFontSize: 18,
              style: GlobalStyles.boldStyle.copyWith(
                color: ColorConstants().yellow2MBKE,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            _beneficiary(),
            SizedBox(
              height: 15,
            ),
            AutoSizeText(
              LocaleKeys.Detail.tr(),
              minFontSize: 14,
              maxFontSize: 18,
              style: GlobalStyles.boldStyle.copyWith(
                color: ColorConstants().yellow2MBKE,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            _widgetDetail(),
            const SizedBox(
              height: 15,
            ),
            BlocListener<MoneyTransferConfigBloc, MoneyTransferConfigState>(
              bloc: moneyTransferConfigBloc,
              listener: (BuildContext context, MoneyTransferConfigState state) {
                // print("HuyGaoBE22:----------------------:MTS Config: " +
                //     state.toString());
                if (state is MoneyTransferConfigDone) {
                  minMoneyTransfer =
                      state.moneyTransferConfigModel.result!.minMoneyTransfer;
                  maxMoneyTransfer =
                      state.moneyTransferConfigModel.result!.maxMoneyTransfer;
                } else if (state is MoneyTransferConfigError) {
                  showDialog(
                      context: context,
                      builder: (context) => ErrorAlert(
                            title: state.message.toString(),
                          ));
                }
              },
              child: GestureDetector(
                onTap: () {
                  if (_disableConfirm()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ConfirmTransferScreen(
                                customerName: mtsCustomerName ?? "",
                                cardID: mtsCardID ?? "",
                                senderAccountNo: accountNo,
                                accountType: txtAccountType ?? "",
                                receiverName: mtsCustomerName ?? "",
                                receiverAccount: checkPaymentType 
                                  ? listSwapAccount[0] 
                                  : bankAccountNo == "" || bankAccountNo == null
                                  ? selectBankAccout
                                  : bankAccountNo ?? "",
                                amount: inputAmount ?? 0,
                                remark: inputRemark ?? "",
                                receiverBankName: beneficiary ?? "",
                                bankName: bankName ?? "",
                                province: mtsProvince ?? "",
                                transferType: subPaymentType[selectPaymentType],
                                checkPaymentType: checkPaymentType
                              )),
                    );
                  }
                },
                child: Container(
                  width: double.infinity,
                  height: 40,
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
            ),
            SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }

  _sender() {
    return BlocListener<UserInformationBloc, UserInformationState>(
      bloc: widget.userInformationBloc,
      listener: (BuildContext context, UserInformationState state) {
        if (state is UserInformationGetCustomerDone) {
          setState(() {
            sender = state.resolutiones.result!.customerNo;
            mtsCustomerName = state.resolutiones.result!.customerName;
            mtsCardID = state.resolutiones.result!.cardID;
            initPaymentType(
                accType: state.resolutiones.result!.accountType,
                paymentType: state.resolutiones.result!.paymentType);
          });
        } else {
          showErrorDialog(context, getCodeECS(int.parse("error")), () {
            Navigator.pop(context);
          });
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Theme.of(context).shadowColor,
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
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
                      mtsCustomerName ?? "-",
                      minFontSize: 14,
                      maxFontSize: 18,
                      textAlign: TextAlign.end,
                      style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(
                    LocaleKeys.mts_moneytransfer_id_card_pass.tr(),
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ),
                  Expanded(
                    child: AutoSizeText(
                      mtsCardID ?? "-",
                      minFontSize: 14,
                      maxFontSize: 18,
                      textAlign: TextAlign.end,
                      style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(
                    LocaleKeys.transfer_account.tr(),
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ),
                  Expanded(
                    child: AutoSizeText(
                      sender ?? "-",
                      minFontSize: 14,
                      maxFontSize: 18,
                      textAlign: TextAlign.end,
                      style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(
                    LocaleKeys.mts_account_no.tr(),
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ),
                  Container(
                    height: 35,
                    padding: EdgeInsets.only(left: 5.0),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          width: 0.5,
                          color: ColorConstants.grey1MBKED,
                        )),
                    child: ChangeAccout(
                        accountNo: subAccoutList[indexSelect].accountNo,
                        spaceBetween: false,
                        onChange: (i) {
                          setState(() {
                            widget.moneyTransferBloc
                                .emit(MoneyTransferInitial());
                            widget.userInformationBloc
                                .emit(UserInformationInitial());
                            accountNo = subAccoutList[i].accountNo!;
                          });

                          widget.moneyTransferBloc
                              .add(MoneyTransfer(accountNo: accountNo));
                          widget.userInformationBloc.add(
                              UserInformationGetCustomer(accountNo: accountNo));
                          swapAccount();
                        }),
                  ),
                ],
              ),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(
                    LocaleKeys.transfer_type.tr(),
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ),
                  _widgetPaymentType(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  _beneficiary() {
    return BlocListener<BankAccountBloc, BankAccountState>(
      bloc: widget.bankAccountBloc,
      listener: (BuildContext context, BankAccountState bankAccountState) {
        if (bankAccountState is SubBankAccountDone) {
          setState(() {
            beneficiary = bankAccountState
                .bankAccountModel.result![itemBankAccount].beneficiary;
            bankName = bankAccountState
                .bankAccountModel.result![itemBankAccount].bankName;
            mtsProvince = bankAccountState
                .bankAccountModel.result![itemBankAccount].province;
          });
        } else if (bankAccountState is BankAccountDisableDone) {
          setState(() {
            beneficiary = mtsCustomerName;
            bankName = "-";
          });
        }
      },
      child: Container(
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
                  children: [
                    AutoSizeText(
                      LocaleKeys.mts_beneficiary.tr(),
                      minFontSize: 14,
                      maxFontSize: 18,
                      style: GlobalStyles.boldStyle
                          .copyWith(color: ColorConstants().grey1MBKE),
                    ),
                    Container(
                      height: 35,
                      padding: EdgeInsets.only(left: 5.0),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            width: 0.5,
                            color: ColorConstants.grey1MBKED,
                          )),
                      child: checkPaymentType
                          ? Container(
                              padding: EdgeInsets.only(top: 8, right: 5),
                              child: AutoSizeText(
                                listSwapAccount[0],
                                minFontSize: 14,
                                maxFontSize: 18,
                                style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().white1MBKE,
                                ),
                              ),
                            )
                          : ChangeBankAccout(
                              spaceBetween: false,
                              onChange: (i) {
                                setState(() {
                                  bankAccountNo =
                                      subBankAccountList[i].bankAccount ??
                                          subBankAccountList[itemBankAccount]
                                              .bankAccount!;
                                  widget.bankAccountBloc
                                      .emit(BankAccountInitial());
                                });
                                widget.bankAccountBloc
                                    .add(SubBankAccount(accountNo: accountNo));
                              }),
                    ),
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        beneficiary ?? "-",
                        minFontSize: 14,
                        maxFontSize: 18,
                        textAlign: TextAlign.end,
                        style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE,
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                checkPaymentType
                    ? Container()
                    : Row(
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
                              bankName ?? '-',
                              minFontSize: 14,
                              maxFontSize: 18,
                              textAlign: TextAlign.end,
                              style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                              ),
                            ),
                          )
                        ],
                      ),
                const SizedBox(
                  height: 15,
                ),
                checkPaymentType
                    ? Container()
                    : Row(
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
                              mtsProvince ?? '-',
                              minFontSize: 14,
                              maxFontSize: 18,
                              textAlign: TextAlign.end,
                              style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                              ),
                            ),
                          )
                        ],
                      )
              ],
            ),
          )),
    );
  }

  _widgetDetail() {
    return BlocListener<MoneyTransferBloc, MoneyTransferState>(
      bloc: widget.moneyTransferBloc,
      listener: (BuildContext context, MoneyTransferState state) {
        if (state is MoneyTransferDone) {
          setState(() {
            moneyTransfer = state.moneyTransferModel.result?.moneyTransfer
                ?.convertDoubleNumber();
            withDrawable = state.moneyTransferModel.result?.withDrawable
                ?.convertDoubleNumber();
          });
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Theme.of(context).shadowColor,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(15.0, 0, 15.0, 15.0),
          child: Column(
            children: [
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(
                    LocaleKeys.The_withdrawn_balance.tr(),
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ),
                  AutoSizeText(
                    moneyTransfer ?? "-",
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().white1MBKE,
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(
                    LocaleKeys.available_amount.tr(),
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ),
                  AutoSizeText(
                    withDrawable ?? "-",
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().white1MBKE,
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(
                    LocaleKeys.transfer_amount.tr(),
                    minFontSize: 14,
                    maxFontSize: 18,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ),
                  Container(
                    width: GetSize().getWidth(context) / 2,
                    padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(
                        color: ColorConstants.grey1MBKED,
                        width: 1,
                      ),
                    ),
                    child: TextFormField(
                      cursorColor: ColorConstants.white1MBKED,
                      controller: textEditingController,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                      ],
                      // autofocus: true,
                      obscureText: false,
                      keyboardType: TextInputType.number,
                      // validator: (value) => value == '.' ? "" : null,
                      // textAlign: TextAlign.end,
                      decoration: InputDecoration(
                        border: InputBorder.none, isDense: true,
                        // hintText: 'New',
                        hintStyle: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().grey1MBKE, fontSize: 12),
                        focusedErrorBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                      ),
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 15,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: AutoSizeText(
                  LocaleKeys.Remark.tr(),
                  minFontSize: 14,
                  maxFontSize: 18,
                  style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().grey1MBKE,
                  ),
                ),
              ),
              SizedBox(
                height: 15,
              ),
              TextFormField(
                cursorColor: ColorConstants.white1MBKED,
                maxLines: null,
                minLines: 2,
                controller: noteEditingController,
                onChanged: (value) {
                  setState(() {
                    inputRemark = value;
                  });
                },
                // autofocus: true,
                obscureText: false,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: ColorConstants().grey1MBKE,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: ColorConstants().grey1MBKE,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  // errorBorder: OutlineInputBorder(
                  //   borderSide: BorderSide(
                  //     color: Color(0x00000000),
                  //     width: 2,
                  //   ),
                  //   borderRadius: BorderRadius.circular(2),
                  // ),
                  // focusedErrorBorder: OutlineInputBorder(
                  //   borderSide: BorderSide(
                  //     color: Color(0x00000000),
                  //     width: 2,
                  //   ),
                  //   borderRadius: BorderRadius.circular(2),
                  // ),
                  // // filled: true,
                ),

                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
