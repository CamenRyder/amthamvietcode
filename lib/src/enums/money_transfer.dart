import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/screens/cash_tranfer/sub_screen/money_transfer_screen.dart';
import 'package:msvn/translations/locate_keys.g.dart';
// import 'package:msvn/main.dart'

class StatusMoneyTransfer {
  Color? statusColorType;
  String? transferText;
  String? statusText;

  StatusMoneyTransfer({this.transferText, this.statusText, this.statusColorType});
}

class HistoryMoneyTransfer {
  String? statusText;

  HistoryMoneyTransfer({this.statusText});
}

class MoneyTransferRule {
  List<num>? transferType;
  String? txtAccountType;

  MoneyTransferRule({this.transferType, this.txtAccountType});
}

MoneyTransferRule processMoneyTransfer(
  num accountType,
  String paymentType
) {
  final List<num> listTransferType = [];
  final mtsAccountType = getAccountType(accountType);
  final mtsPaymentType = getPaymentType(paymentType);
  String? txtAccountType;
  if (mtsPaymentType == Money_Transfer_Type.ACCOUNT_PAYMENT_TYPE_02) {  //payment type = "02" => TK LINK
    if (mtsAccountType == Money_Transfer_Type.ACCOUNT_TYPE_NORMAL) {  // account type = 1
      listTransferType.clear();
      listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_INTERNAL_CASHMARGIN));
      txtAccountType = LocaleKeys.mts_account_normal.tr();
    } else if (mtsAccountType == Money_Transfer_Type.ACCOUNT_TYPE_MARGIN) {
      listTransferType.clear();
      listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_INTERNAL));
      listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_INTERNAL_CASHMARGIN));
      txtAccountType = LocaleKeys.mts_account_margin.tr();
      // listTransferType.add(getlistTransferType(object: Money_Transfer_Type.Nothing));
    }
  } else if (mtsPaymentType == Money_Transfer_Type.ACCOUNT_PAYMENT_TYPE_60) { //payment type = "60" => TK TỔNG
    if (mtsAccountType == Money_Transfer_Type.ACCOUNT_TYPE_NORMAL) {
      if (listSwapAccount.length > 1) {
        listTransferType.clear();
        listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_BOOKING_BEFOR));
        listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_INTERNAL));
        listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_INTERNAL_CASHMARGIN));
        txtAccountType = LocaleKeys.mts_account_normal.tr();
      } else {
        listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_BOOKING_BEFOR));
        listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_INTERNAL));
        txtAccountType = LocaleKeys.mts_account_normal.tr();
      }
    } else if (mtsAccountType == Money_Transfer_Type.ACCOUNT_TYPE_MARGIN) {
      listTransferType.clear();
      listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_BOOKING_BEFOR));
      listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_INTERNAL));
      listTransferType.add(getlistTransferType(object: Money_Transfer_Type.TRANSFER_TYPE_INTERNAL_CASHMARGIN));
      txtAccountType = LocaleKeys.mts_account_margin.tr();
      // listTransferType.add(getlistTransferType(object: Money_Transfer_Type.Nothing));
    }
  }

  return MoneyTransferRule(
    transferType: listTransferType,
    txtAccountType: txtAccountType
  );
}

StatusMoneyTransfer processMoneyTransferStatus(
  num transferType,
  num statusType
) {
  // String? transferText;
  // String? statusText;
  // Color? statusColorType;

  final mtfTransferType = getMoneyTransferStatus(transferType);
  final mtfStatusType = getMoneyTransferStatus(statusType);
  print("processMoneyTransferStatus: mtfTransferType " + mtfTransferType.toString());
  print("processMoneyTransferStatus: mtfStatusType " + mtfStatusType.toString());
  final transfer = getTextMoneyTransferStatus(object: mtfTransferType);
  final status = getTextMoneyTransferStatus(object: mtfStatusType);
  final color = getColorMoneyTransferStatus(object: mtfStatusType);

  return StatusMoneyTransfer(
    transferText: transfer,
    statusText: status,
    statusColorType: color
  );
}

HistoryMoneyTransfer processMoneyTransferHistory(
  num statusType
) {
  final _mtfStatusType = getMoneyTransferHistory(statusType);
  print("processMoneyTransferHistory: _mtfStatusType " + _mtfStatusType.toString());
  final status = getTextMoneyTransferHistory(object: _mtfStatusType);
  return HistoryMoneyTransfer(
    statusText: status
  );
}

enum Money_Transfer_Type {
  //KEM
  TRANSFER_TYPE_BOOKING_BEFOR,
  TRANSFER_TYPE_INTERNAL,
  TRANSFER_TYPE_INTERNAL_CASHMARGIN,
  ACCOUNT_TYPE_NORMAL,
  ACCOUNT_TYPE_MARGIN,
  ACCOUNT_PAYMENT_TYPE_02,
  ACCOUNT_PAYMENT_TYPE_60,
  Nothing,
}

enum Money_Transfer_Status_Type {
  //KEM
  kWaitingProcess,
  kProcessing,
  kWaitingConfirm,
  kWaitingAtBank,
  kProcessingAtBankByStaff,
  kFirstApproval,
  kSecondApproval,
  kAccepted,
  kFinishedAtBank,
  kRejected,
  kRejectedAtBank,
  kCanceled,
  kStatus00,
  kStatus01,
  kStatus03,
  kStatus04,
  kStatus05,
  Nothing,
}

enum Money_Transfer_History_Type {
  //KEM
  transferHistoryAll,
  transferHistoryMatched,
  transferHistoryRejected,
  transferHistoryCancelDeal,
  transferFinishedAtBank,
  transferRejectedAtBank,
  Nothing,
}

Money_Transfer_Type getAccountType(num code) {
  switch (code) {
    case 1:
      return Money_Transfer_Type.ACCOUNT_TYPE_NORMAL;
    case 6:
      return Money_Transfer_Type.ACCOUNT_TYPE_MARGIN;
    default:
      return Money_Transfer_Type.Nothing;
  }
}

Money_Transfer_Type getPaymentType(String code) {
  switch (code) {
    case "02":
      return Money_Transfer_Type.ACCOUNT_PAYMENT_TYPE_02;
    case "60":
      return Money_Transfer_Type.ACCOUNT_PAYMENT_TYPE_60;
    default:
      return Money_Transfer_Type.Nothing;
  }
}

Money_Transfer_Type getListTransferType(num code) {
  switch (code) {
    case 2:
      return Money_Transfer_Type.TRANSFER_TYPE_BOOKING_BEFOR;
    case 3:
      return Money_Transfer_Type.TRANSFER_TYPE_INTERNAL;
    case 7:
      return Money_Transfer_Type.TRANSFER_TYPE_INTERNAL_CASHMARGIN;
    default:
      return Money_Transfer_Type.Nothing;
  }
}

num getlistTransferType({required object}) {
  switch (object) {
    case Money_Transfer_Type.TRANSFER_TYPE_BOOKING_BEFOR:
      return 2;
    case Money_Transfer_Type.TRANSFER_TYPE_INTERNAL:
      return 3;
    case Money_Transfer_Type.TRANSFER_TYPE_INTERNAL_CASHMARGIN:
      return 7;
    default:
      return -1;
  }
}

Money_Transfer_Status_Type getMoneyTransferStatus (num code) {
  switch (code) {
    case 1:
      return Money_Transfer_Status_Type.kWaitingProcess;
    case 2:
      return Money_Transfer_Status_Type.kProcessing;
    case 3:
      return Money_Transfer_Status_Type.kAccepted;
    case 4:
      return Money_Transfer_Status_Type.kRejected;
    case 5:
      return Money_Transfer_Status_Type.kCanceled;
    case 6:
      return Money_Transfer_Status_Type.kWaitingConfirm;
    case 7:
      return Money_Transfer_Status_Type.kWaitingAtBank;
    case 8:
      return Money_Transfer_Status_Type.kProcessingAtBankByStaff;
    case 9:
      return Money_Transfer_Status_Type.kFinishedAtBank;
    case 10:
      return Money_Transfer_Status_Type.kRejectedAtBank;
    case 11:
      return Money_Transfer_Status_Type.kStatus00;
    case 12:
      return Money_Transfer_Status_Type.kStatus01;
    case 13: 
      return Money_Transfer_Status_Type.kStatus03;
    case 14:
      return Money_Transfer_Status_Type.kStatus04;
    case 15:
      return Money_Transfer_Status_Type.kStatus05;
    case 81:
      return Money_Transfer_Status_Type.kFirstApproval;
    case 82:
      return Money_Transfer_Status_Type.kSecondApproval;
    default:
      return Money_Transfer_Status_Type.Nothing;
  }
}

Money_Transfer_History_Type getMoneyTransferHistory (num code) {
  switch (code) {
    case -1:
      return Money_Transfer_History_Type.transferHistoryAll;
    case 3:
      return Money_Transfer_History_Type.transferHistoryMatched;
    case 4:
      return Money_Transfer_History_Type.transferHistoryRejected;
    case 5:
      return Money_Transfer_History_Type.transferHistoryCancelDeal;
    case 9:
      return Money_Transfer_History_Type.transferFinishedAtBank;
    case 10:
      return Money_Transfer_History_Type.transferRejectedAtBank;
    default:
      return Money_Transfer_History_Type.Nothing;
  }
}

String getTextMoneyTransfer(num code) {
  switch(code) {
    case 2: //TRANSFER_TYPE_BOOKING_BEFOR
      return LocaleKeys.moneyTransferNormalType2.tr();
    case 3: //TRANSFER_TYPE_INTERNAL
      return LocaleKeys.moneyTransferNormalType3.tr();
    case 7: //TRANSFER_TYPE_INTERNAL_CASHMARGIN
      return LocaleKeys.moneyTransferNormalType7.tr();
    default:
      return "-";
  }
}

String getTextMoneyTransferStatus({required object}) {
  switch(object) {
    case Money_Transfer_Status_Type.kWaitingProcess:
      return LocaleKeys.pending.tr();
    case Money_Transfer_Status_Type.kProcessing:
      return LocaleKeys.MT_Processing.tr();
    case Money_Transfer_Status_Type.kAccepted:
      return LocaleKeys.MT_Status_Finished.tr();
    case Money_Transfer_Status_Type.kRejected:
      return LocaleKeys.MT_Rejected.tr();
    case Money_Transfer_Status_Type.kCanceled:
      return LocaleKeys.MT_Canceled.tr();
    case Money_Transfer_Status_Type.kWaitingConfirm:
      return LocaleKeys.MT_Waiting_Confirm.tr();
    case Money_Transfer_Status_Type.kWaitingAtBank:
      return LocaleKeys.MT_Waiting_At_Bank.tr();
    case Money_Transfer_Status_Type.kProcessingAtBankByStaff:
      return LocaleKeys.MT_Processing_At_Bank_By_Staff.tr();
    case Money_Transfer_Status_Type.kFinishedAtBank:
      return LocaleKeys.MT_Finished_At_Bank.tr();
    case Money_Transfer_Status_Type.kRejectedAtBank:
      return LocaleKeys.MT_Rejected_At_Bank.tr();
    case Money_Transfer_Status_Type.kStatus00:
      return LocaleKeys.Status00.tr();
    case Money_Transfer_Status_Type.kStatus01:
      return LocaleKeys.Status01.tr();
    case Money_Transfer_Status_Type.kStatus03:
      return LocaleKeys.Status03.tr();
    case Money_Transfer_Status_Type.kStatus04:
      return LocaleKeys.Status04.tr();
    case Money_Transfer_Status_Type.kStatus05:
      return LocaleKeys.Status05.tr();
    case Money_Transfer_Status_Type.kFirstApproval:
      return LocaleKeys.MT_First_Approval.tr();
    case Money_Transfer_Status_Type.kSecondApproval:
      return LocaleKeys.MT_Second_Approval.tr();
    default:
      return "";
  }
}

String getTextMoneyTransferHistory({required object}) {
  switch(object) {
    case Money_Transfer_History_Type.transferHistoryAll:
      return LocaleKeys.all.tr();
    case Money_Transfer_History_Type.transferHistoryMatched:
      return LocaleKeys.Finished.tr();
    case Money_Transfer_History_Type.transferHistoryRejected:
      return LocaleKeys.rejected.tr();
    case Money_Transfer_History_Type.transferHistoryCancelDeal:
      return LocaleKeys.MT_Canceled.tr();
    case Money_Transfer_History_Type.transferFinishedAtBank:
      return LocaleKeys.MT_Finished_At_Bank.tr();
    case Money_Transfer_History_Type.transferRejectedAtBank:
      return LocaleKeys.MT_Rejected_At_Bank.tr();
    default:
      return "";
  }
}

Color getColorMoneyTransferStatus({required object}) {
  switch(object) {
    case Money_Transfer_Status_Type.kAccepted:
      return const Color(0xFF11DE63);
    case Money_Transfer_Status_Type.kFinishedAtBank:
      return const Color(0xFF11DE63);
    case Money_Transfer_Status_Type.kStatus03:
      return const Color(0xFF11DE63);
    case Money_Transfer_Status_Type.kRejected:
      return const Color(0xFFFC2222);
    case Money_Transfer_Status_Type.kRejectedAtBank:
      return const Color(0xFFFC2222);
    case Money_Transfer_Status_Type.kCanceled:
      return const Color(0xFFFC2222);
    case Money_Transfer_Status_Type.kStatus01:
      return const Color(0xFFFC2222);
    case Money_Transfer_Status_Type.kStatus05:
      return const Color(0xFFFC2222);
    default:
      return Colors.white;
  }
}

